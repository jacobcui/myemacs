/* mermaid-zoom.js - inlined into mermaid-header.html by build-mermaid-header.sh.
 *
 * Initialises mermaid, renders every ```mermaid diagram on the page, then adds
 * a zoom/pan toolbar to each one.
 *
 * Zooming is done by rewriting the SVG viewBox rather than by a CSS transform,
 * so the vector artwork is always re-rendered crisply at the new scale and the
 * diagram's layout box never changes size (no page reflow, no scrollbars).
 *
 * Controls
 *   magnifier -/+  zoom out / in about the centre
 *   percentage     click to reset to 100%
 *   expand icon    fullscreen (in fullscreen the plain scroll wheel also zooms)
 *   drag           pan, once zoomed past 100%
 *   ctrl/⌘+wheel   zoom about the pointer (trackpad pinch maps to this)
 *   plain wheel    scrolls the page as usual, so long documents stay scrollable
 *   double-click   zoom in 2x at the pointer
 */
(function () {
  'use strict';

  if (!window.mermaid) {
    return;
  }

  mermaid.initialize({
    startOnLoad: false,
    securityLevel: 'loose',
    theme: 'default',
    flowchart: { htmlLabels: true, useMaxWidth: true },
    themeVariables: { fontSize: '14px' }
  });

  var MIN_SCALE = 0.1;
  var MAX_SCALE = 40;
  var STEP = 1.3;
  var WHEEL_STEP = 1.15;

  var ICONS = {
    zoomOut:
      '<svg width="15" height="15" viewBox="0 0 16 16" fill="none" stroke="currentColor" ' +
      'stroke-width="1.6" stroke-linecap="round"><circle cx="6.75" cy="6.75" r="4.25"/>' +
      '<line x1="10" y1="10" x2="14" y2="14"/><line x1="4.75" y1="6.75" x2="8.75" y2="6.75"/></svg>',
    zoomIn:
      '<svg width="15" height="15" viewBox="0 0 16 16" fill="none" stroke="currentColor" ' +
      'stroke-width="1.6" stroke-linecap="round"><circle cx="6.75" cy="6.75" r="4.25"/>' +
      '<line x1="10" y1="10" x2="14" y2="14"/><line x1="4.75" y1="6.75" x2="8.75" y2="6.75"/>' +
      '<line x1="6.75" y1="4.75" x2="6.75" y2="8.75"/></svg>',
    expand:
      '<svg width="15" height="15" viewBox="0 0 16 16" fill="none" stroke="currentColor" ' +
      'stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><path d="M6 2H2v4"/>' +
      '<path d="M10 2h4v4"/><path d="M14 10v4h-4"/><path d="M2 10v4h4"/></svg>',
    shrink:
      '<svg width="15" height="15" viewBox="0 0 16 16" fill="none" stroke="currentColor" ' +
      'stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><path d="M2 6h4V2"/>' +
      '<path d="M14 6h-4V2"/><path d="M10 14v-4h4"/><path d="M6 14v-4H2"/></svg>'
  };

  function button(html, title, extraClass) {
    var b = document.createElement('button');
    b.type = 'button';
    b.className = 'mz-btn' + (extraClass ? ' ' + extraClass : '');
    b.title = title;
    b.setAttribute('aria-label', title);
    b.innerHTML = html;
    return b;
  }

  function enhance(el) {
    if (el.classList.contains('mz-ready')) {
      return;
    }

    var svg = el.querySelector('svg');
    var box = svg && svg.viewBox && svg.viewBox.baseVal;
    if (!svg || !box || !box.width || !box.height) {
      return; // nothing rendered
    }
    if (/Syntax error in text/.test(svg.textContent || '')) {
      return; // leave mermaid's own error graphic alone
    }

    el.classList.add('mz-ready');

    var base = { x: box.x, y: box.y, w: box.width, h: box.height };
    var scale = 1;
    var cx = base.x + base.w / 2;
    var cy = base.y + base.h / 2;

    var toolbar = document.createElement('div');
    toolbar.className = 'mz-toolbar';
    var zoomOutBtn = button(ICONS.zoomOut, 'Zoom out');
    var pctBtn = button('<span>100%</span>', 'Reset zoom to 100%', 'mz-pct');
    var zoomInBtn = button(ICONS.zoomIn, 'Zoom in');
    var separator = document.createElement('span');
    separator.className = 'mz-sep';
    var fullBtn = button(ICONS.expand, 'Toggle fullscreen');
    toolbar.appendChild(zoomOutBtn);
    toolbar.appendChild(pctBtn);
    toolbar.appendChild(zoomInBtn);
    toolbar.appendChild(separator);
    toolbar.appendChild(fullBtn);
    el.appendChild(toolbar);

    var pctLabel = pctBtn.firstChild;

    function render() {
      var w = base.w / scale;
      var h = base.h / scale;
      svg.setAttribute('viewBox', (cx - w / 2) + ' ' + (cy - h / 2) + ' ' + w + ' ' + h);
      pctLabel.textContent = Math.round(scale * 100) + '%';
      el.classList.toggle('mz-pannable', scale > 1.001);
    }

    function reset() {
      scale = 1;
      cx = base.x + base.w / 2;
      cy = base.y + base.h / 2;
      render();
    }

    /* Zoom by `factor`, keeping the point (px, py) - in SVG user units - pinned
       on screen. Falls back to the current centre when no focal point is given. */
    function zoomAt(factor, px, py) {
      var next = Math.min(MAX_SCALE, Math.max(MIN_SCALE, scale * factor));
      var applied = next / scale;
      if (applied === 1) {
        return;
      }
      if (typeof px !== 'number' || typeof py !== 'number') {
        px = cx;
        py = cy;
      }
      cx = px + (cx - px) / applied;
      cy = py + (cy - py) / applied;
      scale = next;
      render();
    }

    /* Screen coordinates -> SVG user coordinates, honouring the current viewBox
       and preserveAspectRatio letterboxing. */
    function toUserSpace(ev) {
      var m = svg.getScreenCTM();
      if (!m) {
        return null;
      }
      var p = svg.createSVGPoint();
      p.x = ev.clientX;
      p.y = ev.clientY;
      return p.matrixTransform(m.inverse());
    }

    function inToolbar(ev) {
      return !!(ev.target && ev.target.closest && ev.target.closest('.mz-toolbar'));
    }

    zoomOutBtn.addEventListener('click', function (ev) {
      ev.stopPropagation();
      zoomAt(1 / STEP);
    });

    zoomInBtn.addEventListener('click', function (ev) {
      ev.stopPropagation();
      zoomAt(STEP);
    });

    pctBtn.addEventListener('click', function (ev) {
      ev.stopPropagation();
      reset();
    });

    function isFullscreen() {
      return document.fullscreenElement === el;
    }

    fullBtn.addEventListener('click', function (ev) {
      ev.stopPropagation();
      if (isFullscreen()) {
        if (document.exitFullscreen) {
          document.exitFullscreen();
        }
      } else if (el.requestFullscreen) {
        el.requestFullscreen().catch(function () {});
      } else if (el.webkitRequestFullscreen) {
        el.webkitRequestFullscreen();
      }
    });

    document.addEventListener('fullscreenchange', function () {
      fullBtn.innerHTML = isFullscreen() ? ICONS.shrink : ICONS.expand;
      fullBtn.title = isFullscreen() ? 'Exit fullscreen' : 'Toggle fullscreen';
    });

    el.addEventListener('wheel', function (ev) {
      // Plain scrolling keeps scrolling the page; ctrl/⌘+wheel (which is also
      // what a trackpad pinch produces) and any wheel while fullscreen zoom.
      if (!(ev.ctrlKey || ev.metaKey || isFullscreen())) {
        return;
      }
      ev.preventDefault();
      var p = toUserSpace(ev);
      zoomAt(ev.deltaY < 0 ? WHEEL_STEP : 1 / WHEEL_STEP, p && p.x, p && p.y);
    }, { passive: false });

    var dragging = false;
    var lastX = 0;
    var lastY = 0;

    el.addEventListener('pointerdown', function (ev) {
      if (ev.button !== 0 || scale <= 1.001 || inToolbar(ev)) {
        return;
      }
      dragging = true;
      lastX = ev.clientX;
      lastY = ev.clientY;
      el.classList.add('mz-panning');
      if (el.setPointerCapture) {
        el.setPointerCapture(ev.pointerId);
      }
      ev.preventDefault();
    });

    el.addEventListener('pointermove', function (ev) {
      if (!dragging) {
        return;
      }
      var rect = svg.getBoundingClientRect();
      if (!rect.width || !rect.height) {
        return;
      }
      cx -= (ev.clientX - lastX) * (base.w / scale) / rect.width;
      cy -= (ev.clientY - lastY) * (base.h / scale) / rect.height;
      lastX = ev.clientX;
      lastY = ev.clientY;
      render();
    });

    function endDrag(ev) {
      if (!dragging) {
        return;
      }
      dragging = false;
      el.classList.remove('mz-panning');
      if (el.releasePointerCapture && ev.pointerId != null &&
          el.hasPointerCapture && el.hasPointerCapture(ev.pointerId)) {
        el.releasePointerCapture(ev.pointerId);
      }
    }

    el.addEventListener('pointerup', endDrag);
    el.addEventListener('pointercancel', endDrag);

    el.addEventListener('dblclick', function (ev) {
      if (inToolbar(ev)) {
        return;
      }
      ev.preventDefault();
      var p = toUserSpace(ev);
      zoomAt(2, p && p.x, p && p.y);
    });

    render();
  }

  function boot() {
    var nodes = Array.prototype.slice.call(document.querySelectorAll('.mermaid'));
    if (!nodes.length) {
      return;
    }
    Promise.resolve()
      .then(function () { return mermaid.run({ nodes: nodes }); })
      .catch(function () { /* mermaid draws its own error graphic per diagram */ })
      .then(function () { nodes.forEach(enhance); });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', boot);
  } else {
    boot();
  }
})();
