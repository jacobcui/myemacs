;; -*- mode: emacs-lisp; lexical-binding: t -*-
;; This file is loaded by Spacemacs at startup.
;; It must be stored in your home directory.

(defun dotspacemacs/layers ()
  "Layer configuration:
This function should only modify configuration layer settings."
  (setq-default
   ;; Base distribution to use. This is a layer contained in the directory
   ;; `+distribution'. For now available distributions are `spacemacs-base'
   ;; or `spacemacs'. (default 'spacemacs)
   dotspacemacs-distribution 'spacemacs

   ;; Lazy installation of layers (i.e. layers are installed only when a file
   ;; with a supported type is opened). Possible values are `all', `unused'
   ;; and `nil'. `unused' will lazy install only unused layers (i.e. layers
   ;; not listed in variable `dotspacemacs-configuration-layers'), `all' will
   ;; lazy install any layer that support lazy installation even the layers
   ;; listed in `dotspacemacs-configuration-layers'. `nil' disable the lazy
   ;; installation feature and you have to explicitly list a layer in the
   ;; variable `dotspacemacs-configuration-layers' to install it.
   ;; (default 'unused)
   dotspacemacs-enable-lazy-installation 'unused

   ;; If non-nil then Spacemacs will ask for confirmation before installing
   ;; a layer lazily. (default t)
   dotspacemacs-ask-for-lazy-installation t

   ;; List of additional paths where to look for configuration layers.
   ;; Paths must have a trailing slash (i.e. "~/.mycontribs/")
   dotspacemacs-configuration-layer-path '()

   ;; List of configuration layers to load.
   dotspacemacs-configuration-layers
   '(windows-scripts
     nginx
     toml
     sql
     (python :variables
             python-backend 'lsp
             ;; Must match what `lsp-disabled-clients' below blocks: with
             ;; `pylsp' selected here AND disabled there, Python buffers got
             ;; no LSP client at all, so the whole SPC m g * family (including
             ;; SPC m g r = xref-find-references) was undefined.  Selecting
             ;; `pyright' also makes the python layer install `lsp-pyright'
             ;; (see its `:toggle' on this variable).
             python-lsp-server 'pyright
             python-formatter 'ruff)
     typescript
     javascript
     vue
     yaml
     emacs-lisp
     ;; Claude Code IDE (local checkout ~/projects/claude-code-ide.el).
     ;; Provides the user-reserved SPC o c prefix and its transient menu.
     claude-code
     ;; Email: Gnus + nnimap (configured from ~/.env in user-config below).
     gnus
     git
     helm
     lsp
     multiple-cursors
     org
     treemacs)


   ;; List of additional packages that will be installed without being wrapped
   ;; in a layer (generally the packages are installed only and should still be
   ;; loaded using load/require/use-package in the user-config section below in
   ;; this file). If you need some configuration for these packages, then
   ;; consider creating a layer. You can also put the configuration in
   ;; `dotspacemacs/user-config'. To use a local version of a package, use the
   ;; `:location' property: '(your-package :location "~/path/to/your-package/")
   ;; Also include the dependencies as they will not be resolved automatically.
   ;; NOTE: `compat' is pinned explicitly because the nightly magit/forge
   ;; require compat 31 (for `set-local' etc.); without it Emacs falls back
   ;; to the too-old built-in compat and magit-status (SPC g s) fails with
   ;; "Symbol's function definition is void: set-local".
   dotspacemacs-additional-packages '(json-mode
                                      exec-path-from-shell
                                      mermaid-mode
                                      compat
                                      ;; Jira integration: magit-like tabular
                                      ;; dashboard/board client (jira.el).
                                      jira
                                      ;; --- Modern IDE project-management stack ---
                                      ;; GitLens-style git gutter (fringe change markers).
                                      diff-hl
                                      ;; GitLens-style inline blame at end of current line.
                                      blamer
                                      ;; VS Code-style "file > class > method" breadcrumb.
                                      breadcrumb
                                      ;; consult + consult-lsp: fast symbol/method navigation.
                                      consult
                                      consult-lsp
                                      ;; dumb-jump: go-to-definition fallback without LSP.
                                      dumb-jump
                                      ;; Keep minesweeper installed: with
                                      ;; dotspacemacs-install-packages 'used-only,
                                      ;; undeclared packages get deleted at startup.
                                      minesweeper)

   ;; A list of packages that cannot be updated.
   dotspacemacs-frozen-packages '()

   ;; A list of packages that will not be installed and loaded.
   dotspacemacs-excluded-packages '(code-review iswitchb)

   ;; Defines the behaviour of Spacemacs when installing packages.
   ;; Possible values are `used-only', `used-but-keep-unused' and `all'.
   ;; `used-only' installs only explicitly used packages and deletes any unused
   ;; packages as well as their unused dependencies. `used-but-keep-unused'
   ;; installs only the used packages but won't delete unused ones. `all'
   ;; installs *all* packages supported by Spacemacs and never uninstalls them.
   ;; (default is `used-only')
   dotspacemacs-install-packages 'used-only))

(defun dotspacemacs/init ()
  "Initialization:
This function is called at the very beginning of Spacemacs startup,
before layer configuration.
It should only modify the values of Spacemacs settings."
  ;; This setq-default sexp is an exhaustive list of all the supported
  ;; spacemacs settings.
  (setq-default
   ;; Maximum allowed time in seconds to contact an ELPA repository.
   ;; (default 5)
   dotspacemacs-elpa-timeout 5

   ;; Set `gc-cons-threshold' and `gc-cons-percentage' when startup finishes.
   ;; This is an advanced option and should not be changed unless you suspect
   ;; performance issues due to garbage collection operations.
   ;; (default '(100000000 0.1))
   dotspacemacs-gc-cons '(100000000 0.1)

   ;; Set `read-process-output-max' when startup finishes.
   ;; This defines how much data is read from a foreign process.
   ;; Setting this >= 1 MB should increase performance for lsp servers
   ;; in emacs 27.
   ;; (default (* 1024 1024))
   dotspacemacs-read-process-output-max (* 1024 1024)

   ;; If non-nil then Spacelpa repository is the primary source to install
   ;; a locked version of packages. If nil then Spacemacs will install the
   ;; latest version of packages from MELPA. Spacelpa is currently in
   ;; experimental state please use only for testing purposes.
   ;; (default nil)
   dotspacemacs-use-spacelpa nil

   ;; If non-nil then verify the signature for downloaded Spacelpa archives.
   ;; (default t)
   dotspacemacs-verify-spacelpa-archives t

   ;; If non-nil then spacemacs will check for updates at startup
   ;; when the current branch is not `develop'. Note that checking for
   ;; new versions works via git commands, thus it calls GitHub services
   ;; whenever you start Emacs. (default nil)
   dotspacemacs-check-for-update nil

   ;; If non-nil, a form that evaluates to a package directory. For example, to
   ;; use different package directories for different Emacs versions, set this
   ;; to `emacs-version'. (default 'emacs-version)
   dotspacemacs-elpa-subdirectory 'emacs-version

   ;; One of `vim', `emacs' or `hybrid'.
   ;; `hybrid' is like `vim' except that `insert state' is replaced by the
   ;; `hybrid state' with `emacs' key bindings. The value can also be a list
   ;; with `:variables' keyword (similar to layers). Check the editing styles
   ;; section of the documentation for details on available variables.
   ;; (default 'vim)
   dotspacemacs-editing-style 'vim

   ;; If non-nil show the version string in the Spacemacs buffer. It will
   ;; appear as (spacemacs version)@(emacs version)
   ;; (default t)
   dotspacemacs-startup-buffer-show-version t

   ;; Specify the startup banner. Default value is `official', it displays
   ;; the official spacemacs logo. An integer value is the index of text
   ;; banner, `random' chooses a random text banner in `core/banners'
   ;; directory. A string value must be a path to an image format supported
   ;; by your Emacs build.
   ;; If the value is nil then no banner is displayed. (default 'official)
   dotspacemacs-startup-banner 'official

   ;; Scale factor controls the scaling (size) of the startup banner. Default
   ;; value is `auto' for scaling the logo automatically to fit all buffer
   ;; contents, to a maximum of the full image height and a minimum of 3 line
   ;; heights. If set to a number (int or float) it is used as a constant
   ;; scaling factor for the default logo size.
   dotspacemacs-startup-banner-scale 'auto

   ;; List of items to show in startup buffer or an association list of
   ;; the form `(list-type . list-size)`. If nil then it is disabled.
   ;; Possible values for list-type are:
   ;; `recents' `recents-by-project' `bookmarks' `projects' `agenda' `todos'.
   ;; List sizes may be nil, in which case
   ;; `spacemacs-buffer-startup-lists-length' takes effect.
   ;; The exceptional case is `recents-by-project', where list-type must be a
   ;; pair of numbers, e.g. `(recents-by-project . (7 .  5))', where the first
   ;; number is the project limit and the second the limit on the recent files
   ;; within a project.
   dotspacemacs-startup-lists '((recents . 5)
                                (projects . 7))

   ;; True if the home buffer should respond to resize events. (default t)
   dotspacemacs-startup-buffer-responsive t

   ;; Show numbers before the startup list lines. (default t)
   dotspacemacs-show-startup-list-numbers t

   ;; The minimum delay in seconds between number key presses. (default 0.4)
   dotspacemacs-startup-buffer-multi-digit-delay 0.4

   ;; If non-nil, show file icons for entries and headings on Spacemacs home buffer.
   ;; This has no effect in terminal or if "nerd-icons" package or the font
   ;; is not installed. (default nil)
   dotspacemacs-startup-buffer-show-icons nil

   ;; Default major mode for a new empty buffer. Possible values are mode
   ;; names such as `text-mode'; and `nil' to use Fundamental mode.
   ;; (default `text-mode')
   dotspacemacs-new-empty-buffer-major-mode 'text-mode

   ;; Default major mode of the scratch buffer (default `text-mode')
   dotspacemacs-scratch-mode 'text-mode

   ;; If non-nil, *scratch* buffer will be persistent. Things you write down in
   ;; *scratch* buffer will be saved and restored automatically.
   dotspacemacs-scratch-buffer-persistent nil

   ;; If non-nil, `kill-buffer' on *scratch* buffer
   ;; will bury it instead of killing.
   dotspacemacs-scratch-buffer-unkillable nil

   ;; Initial message in the scratch buffer, such as "Welcome to Spacemacs!"
   ;; (default nil)
   dotspacemacs-initial-scratch-message nil

   ;; List of themes, the first of the list is loaded when spacemacs starts.
   ;; Press `SPC T n' to cycle to the next theme in the list (works great
   ;; with 2 themes variants, one dark and one light). A theme from external
   ;; package can be defined with `:package', or a theme can be defined with
   ;; `:location' to download the theme package, refer the themes section in
   ;; DOCUMENTATION.org for the full theme specifications.
   dotspacemacs-themes '(spacemacs-dark
                         spacemacs-light)

   ;; Set the theme for the Spaceline. Supported themes are `spacemacs',
   ;; `all-the-icons', `custom', `doom', `vim-powerline' and `vanilla'. The
   ;; first three are spaceline themes. `doom' is the doom-emacs mode-line.
   ;; `vanilla' is default Emacs mode-line. `custom' is a user defined themes,
   ;; refer to the DOCUMENTATION.org for more info on how to create your own
   ;; spaceline theme. Value can be a symbol or list with additional properties.
   ;; (default '(spacemacs :separator wave :separator-scale 1.5))
   dotspacemacs-mode-line-theme 'doom

   ;; If non-nil the cursor color matches the state color in GUI Emacs.
   ;; (default t)
   dotspacemacs-colorize-cursor-according-to-state t

   ;; Default font or prioritized list of fonts. This setting has no effect when
   ;; running Emacs in terminal. The font set here will be used for default and
   ;; fixed-pitch faces. The `:size' can be specified as
   ;; a non-negative integer (pixel size), or a floating-point (point size).
   ;; Point size is recommended, because it's device independent. (default 10.0)
   dotspacemacs-default-font '("JetBrainsMono Nerd Font"
                               :size 14.0
                               :weight normal
                               :width normal)

   ;; Default icons font, it can be `all-the-icons' or `nerd-icons'.
   ;; doom-modeline icons use nerd-icons (Symbols Nerd Font Mono).
   dotspacemacs-default-icons-font 'nerd-icons

   ;; The leader key (default "SPC")
   dotspacemacs-leader-key "SPC"

   ;; The key used for Emacs commands `M-x' (after pressing on the leader key).
   ;; (default "SPC")
   dotspacemacs-emacs-command-key "SPC"

   ;; The key used for Vim Ex commands (default ":")
   dotspacemacs-ex-command-key ":"

   ;; The leader key accessible in `emacs state' and `insert state'
   ;; (default "M-m")
   dotspacemacs-emacs-leader-key "M-m"

   ;; Major mode leader key is a shortcut key which is the equivalent of
   ;; pressing `<leader> m`. Set it to `nil` to disable it. (default ",")
   dotspacemacs-major-mode-leader-key ","

   ;; Major mode leader key accessible in `emacs state' and `insert state'.
   ;; (default "C-M-m" for terminal mode, "M-<return>" for GUI mode).
   ;; Thus M-RET should work as leader key in both GUI and terminal modes.
   ;; C-M-m also should work in terminal mode, but not in GUI mode.
   dotspacemacs-major-mode-emacs-leader-key (if window-system "M-<return>" "C-M-m")

   ;; These variables control whether separate commands are bound in the GUI to
   ;; the key pairs `C-i', `TAB' and `C-m', `RET'.
   ;; Setting it to a non-nil value, allows for separate commands under `C-i'
   ;; and TAB or `C-m' and `RET'.
   ;; In the terminal, these pairs are generally indistinguishable, so this only
   ;; works in the GUI. (default nil)
   dotspacemacs-distinguish-gui-tab nil

   ;; Name of the default layout (default "Default")
   dotspacemacs-default-layout-name "Default"

   ;; If non-nil the default layout name is displayed in the mode-line.
   ;; (default nil)
   dotspacemacs-display-default-layout nil

   ;; If non-nil then the last auto saved layouts are resumed automatically upon
   ;; start. (default nil)
   dotspacemacs-auto-resume-layouts t

   ;; If non-nil, auto-generate layout name when creating new layouts. Only has
   ;; effect when using the "jump to layout by number" commands. (default nil)
   dotspacemacs-auto-generate-layout-names nil

   ;; Size (in MB) above which spacemacs will prompt to open the large file
   ;; literally to avoid performance issues. Opening a file literally means that
   ;; no major mode or minor modes are active. (default is 1)
   dotspacemacs-large-file-size 1

   ;; Location where to auto-save files. Possible values are `original' to
   ;; auto-save the file in-place, `cache' to auto-save the file to another
   ;; file stored in the cache directory and `nil' to disable auto-saving.
   ;; (default 'cache)
   dotspacemacs-auto-save-file-location 'cache

   ;; Maximum number of rollback slots to keep in the cache. (default 5)
   dotspacemacs-max-rollback-slots 5

   ;; If non-nil, the paste transient-state is enabled. While enabled, after you
   ;; paste something, pressing `C-j' and `C-k' several times cycles through the
   ;; elements in the `kill-ring'. (default nil)
   dotspacemacs-enable-paste-transient-state nil

   ;; Which-key delay in seconds. The which-key buffer is the popup listing
   ;; the commands bound to the current keystroke sequence. (default 0.4)
   dotspacemacs-which-key-delay 0.4

   ;; Which-key frame position. Possible values are `right', `bottom' and
   ;; `right-then-bottom'. right-then-bottom tries to display the frame to the
   ;; right; if there is insufficient space it displays it at the bottom.
   ;; It is also possible to use a posframe with the following cons cell
   ;; `(posframe . position)' where position can be one of `center',
   ;; `top-center', `bottom-center', `top-left-corner', `top-right-corner',
   ;; `top-right-corner', `bottom-left-corner' or `bottom-right-corner'
   ;; (default 'bottom)
   dotspacemacs-which-key-position 'bottom

   ;; Control where `switch-to-buffer' displays the buffer. If nil,
   ;; `switch-to-buffer' displays the buffer in the current window even if
   ;; another same-purpose window is available. If non-nil, `switch-to-buffer'
   ;; displays the buffer in a same-purpose window even if the buffer can be
   ;; displayed in the current window. (default nil)
   dotspacemacs-switch-to-buffer-prefers-purpose nil

   ;; Make consecutive tab key presses after commands such as
   ;; `spacemacs/alternate-buffer' (SPC TAB) cycle through previous
   ;; buffers/windows/etc. Please see the option's docstring for more information.
   ;; Set the option to t in order to enable cycling for all current and
   ;; future cycling commands. Alternatively, choose a subset of the currently
   ;; supported commands: '(alternate-buffer alternate-window). (default nil)
   dotspacemacs-enable-cycling nil

   ;; Whether side windows (such as those created by treemacs or neotree)
   ;; are kept or minimized by `spacemacs/toggle-maximize-window' (SPC w m).
   ;; (default t)
   dotspacemacs-maximize-window-keep-side-windows t

   ;; If nil, no load-hints enabled. If t, enable the `load-hints' which will
   ;; put the most likely path on the top of `load-path' to reduce walking
   ;; through the whole `load-path'. It's an experimental feature to speedup
   ;; Spacemacs on Windows. Refer the FAQ.org "load-hints" session for details.
   dotspacemacs-enable-load-hints nil

   ;; If t, enable the `package-quickstart' feature to avoid full package
   ;; loading, otherwise no `package-quickstart' attemption (default nil).
   ;; Refer the FAQ.org "package-quickstart" section for details.
   dotspacemacs-enable-package-quickstart nil

   ;; If non-nil a progress bar is displayed when spacemacs is loading. This
   ;; may increase the boot time on some systems and emacs builds, set it to
   ;; nil to boost the loading time. (default t)
   dotspacemacs-loading-progress-bar t

   ;; If non-nil the frame is fullscreen when Emacs starts up. (default nil)
   ;; (Emacs 24.4+ only)
   dotspacemacs-fullscreen-at-startup nil

   ;; If non-nil `spacemacs/toggle-fullscreen' will not use native fullscreen.
   ;; Use to disable fullscreen animations in OSX. (default nil)
   dotspacemacs-fullscreen-use-non-native nil

   ;; If non-nil the frame is maximized when Emacs starts up.
   ;; Takes effect only if `dotspacemacs-fullscreen-at-startup' is nil.
   ;; (default t) (Emacs 24.4+ only)
   dotspacemacs-maximized-at-startup t

   ;; If non-nil the frame is undecorated when Emacs starts up. Combine this
   ;; variable with `dotspacemacs-maximized-at-startup' to obtain fullscreen
   ;; without external boxes. Also disables the internal border. (default nil)
   dotspacemacs-undecorated-at-startup nil

   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's active or selected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-active-transparency 90

   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's inactive or deselected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-inactive-transparency 90

   ;; A value from the range (0..100), in increasing opacity, which describes the
   ;; transparency level of a frame background when it's active or selected. Transparency
   ;; can be toggled through `toggle-background-transparency'. (default 90)
   dotspacemacs-background-transparency 90

   ;; If non-nil show the titles of transient states. (default t)
   dotspacemacs-show-transient-state-title t

   ;; If non-nil show the color guide hint for transient state keys. (default t)
   dotspacemacs-show-transient-state-color-guide t

   ;; If non-nil unicode symbols are displayed in the mode line.
   ;; If you use Emacs as a daemon and wants unicode characters only in GUI set
   ;; the value to quoted `display-graphic-p'. (default t)
   dotspacemacs-mode-line-unicode-symbols t

   ;; If non-nil smooth scrolling (native-scrolling) is enabled. Smooth
   ;; scrolling overrides the default behavior of Emacs which recenters point
   ;; when it reaches the top or bottom of the screen. (default t)
   dotspacemacs-smooth-scrolling t

   ;; Show the scroll bar while scrolling. The auto hide time can be configured
   ;; by setting this variable to a number. (default t)
   dotspacemacs-scroll-bar-while-scrolling t

   ;; Control line numbers activation.
   ;; If set to `t', `relative' or `visual' then line numbers are enabled in all
   ;; `prog-mode' and `text-mode' derivatives. If set to `relative', line
   ;; numbers are relative. If set to `visual', line numbers are also relative,
   ;; but only visual lines are counted. For example, folded lines will not be
   ;; counted and wrapped lines are counted as multiple lines.
   ;; This variable can also be set to a property list for finer control:
   ;; '(:relative nil
   ;;   :visual nil
   ;;   :disabled-for-modes dired-mode
   ;;                       doc-view-mode
   ;;                       markdown-mode
   ;;                       org-mode
   ;;                       pdf-view-mode
   ;;                       text-mode
   ;;   :size-limit-kb 1000)
   ;; When used in a plist, `visual' takes precedence over `relative'.
   ;; (default nil)
   dotspacemacs-line-numbers t

   ;; Code folding method. Possible values are `evil', `origami' and `vimish'.
   ;; (default 'evil)
   dotspacemacs-folding-method 'origami

   ;; If non-nil and `dotspacemacs-activate-smartparens-mode' is also non-nil,
   ;; `smartparens-strict-mode' will be enabled in programming modes.
   ;; (default nil)
   dotspacemacs-smartparens-strict-mode nil

   ;; If non-nil smartparens-mode will be enabled in programming modes.
   ;; (default t)
   dotspacemacs-activate-smartparens-mode t

   ;; If non-nil pressing the closing parenthesis `)' key in insert mode passes
   ;; over any automatically added closing parenthesis, bracket, quote, etc...
   ;; This can be temporary disabled by pressing `C-q' before `)'. (default nil)
   dotspacemacs-smart-closing-parenthesis nil

   ;; Select a scope to highlight delimiters. Possible values are `any',
   ;; `current', `all' or `nil'. Default is `all' (highlight any scope and
   ;; emphasis the current one). (default 'all)
   dotspacemacs-highlight-delimiters 'all

   ;; If non-nil, start an Emacs server if one is not already running.
   ;; (default nil)
   dotspacemacs-enable-server t

   ;; Set the emacs server socket location.
   ;; If nil, uses whatever the Emacs default is, otherwise a directory path
   ;; like \"~/.emacs.d/server\". It has no effect if
   ;; `dotspacemacs-enable-server' is nil.
   ;; (default nil)
   dotspacemacs-server-socket-dir nil

   ;; If non-nil, advise quit functions to keep server open when quitting.
   ;; (default nil)
   dotspacemacs-persistent-server nil

   ;; List of search tool executable names. Spacemacs uses the first installed
   ;; tool of the list. Supported tools are `rg', `ag', `ack' and `grep'.
   ;; (default '("rg" "ag" "ack" "grep"))
   dotspacemacs-search-tools '("rg" "ag" "ack" "grep")

   ;; The backend used for undo/redo functionality. Possible values are
   ;; `undo-redo', `undo-fu' and `undo-tree' see also `evil-undo-system'.
   ;; Note that saved undo history does not get transferred when changing
   ;; your undo system from or to undo-tree. (default `undo-redo')
   dotspacemacs-undo-system 'undo-redo

   ;; Format specification for setting the frame title.
   ;; %a - the `abbreviated-file-name', or `buffer-name'
   ;; %t - `projectile-project-name'
   ;; %I - `invocation-name'
   ;; %S - `system-name'
   ;; %U - contents of $USER
   ;; %b - buffer name
   ;; %f - visited file name
   ;; %F - frame name
   ;; %s - process status
   ;; %p - percent of buffer above top of window, or Top, Bot or All
   ;; %P - percent of buffer above bottom of window, perhaps plus Top, or Bot or All
   ;; %m - mode name
   ;; %n - Narrow if appropriate
   ;; %z - mnemonics of buffer, terminal, and keyboard coding systems
   ;; %Z - like %z, but including the end-of-line format
   ;; If nil then Spacemacs uses default `frame-title-format' to avoid
   ;; performance issues, instead of calculating the frame title by
   ;; `spacemacs/title-prepare' all the time.
   ;; (default "%I@%S")
   dotspacemacs-frame-title-format "%I@%S"

   ;; Format specification for setting the icon title format
   ;; (default nil - same as frame-title-format)
   dotspacemacs-icon-title-format nil

   ;; Color highlight trailing whitespace in all prog-mode and text-mode derived
   ;; modes such as c++-mode, python-mode, emacs-lisp, html-mode, rst-mode etc.
   ;; (default t)
   dotspacemacs-show-trailing-whitespace t

   ;; Delete whitespace while saving buffer. Possible values are `all'
   ;; to aggressively delete empty line and long sequences of whitespace,
   ;; `trailing' to delete only the whitespace at end of lines, `changed' to
   ;; delete only whitespace for changed lines or `nil' to disable cleanup.
   ;; The variable `global-spacemacs-whitespace-cleanup-modes' controls
   ;; which major modes have whitespace cleanup enabled or disabled
   ;; by default.
   ;; (default nil)
   dotspacemacs-whitespace-cleanup 'trailing

   ;; If non-nil activate `clean-aindent-mode' which tries to correct
   ;; virtual indentation of simple modes. This can interfere with mode specific
   ;; indent handling like has been reported for `go-mode'.
   ;; If it does deactivate it here.
   ;; (default t)
   dotspacemacs-use-clean-aindent-mode t

   ;; Accept SPC as y for prompts if non-nil. (default nil)
   dotspacemacs-use-SPC-as-y nil

   ;; If non-nil shift your number row to match the entered keyboard layout
   ;; (only in insert state). Currently supported keyboard layouts are:
   ;; `qwerty-us', `qwertz-de' and `querty-ca-fr'.
   ;; New layouts can be added in `spacemacs-editing' layer.
   ;; (default nil)
   dotspacemacs-swap-number-row nil

   ;; Either nil or a number of seconds. If non-nil zone out after the specified
   ;; number of seconds. (default nil)
   dotspacemacs-zone-out-when-idle nil

   ;; Run `spacemacs/prettify-org-buffer' when
   ;; visiting README.org files of Spacemacs.
   ;; (default nil)
   dotspacemacs-pretty-docs nil

   ;; If nil the home buffer shows the full path of agenda items
   ;; and todos. If non-nil only the file name is shown.
   dotspacemacs-home-shorten-agenda-source nil

   ;; If non-nil then byte-compile some of Spacemacs files.
   dotspacemacs-byte-compile nil))

(defun dotspacemacs/user-env ()
  "Environment variables setup.
This function defines the environment variables for your Emacs session. By
default it calls `spacemacs/load-spacemacs-env' which loads the environment
variables declared in `~/.spacemacs.env' or `~/.spacemacs.d/.spacemacs.env'.
See the header of this file for more information."
  (spacemacs/load-spacemacs-env)
  )

(defun dotspacemacs/user-init ()
  "Initialization for user code:
This function is called immediately after `dotspacemacs/init', before layer
configuration.
It is mostly for variables that should be set before packages are loaded.
If you are unsure, try setting them in `dotspacemacs/user-config' first."
  ;; Some installed packages still load Emacs's obsolete pre-cl-lib libraries
  ;; (origami-parsers -> cl.el, js-doc -> iswitchb.el), and loading those
  ;; files prints "Package <name> is deprecated" at startup.  `cl-functions'
  ;; silences the byte-compiler's cl warnings; `obsolete' silences the
  ;; load-time notices (`do-after-load-evaluation' honours this setting, so
  ;; `bytecomp' must be loaded before those packages are).
  (require 'bytecomp)
  (setq byte-compile-warnings '(not cl-functions obsolete))

  ;; Ensure file extensions map to correct major modes (must run before layers!)
  (add-to-list 'auto-mode-alist '("\\.py\\'" . python-mode))
  (add-to-list 'auto-mode-alist '("\\.vue\\'" . vue-mode))
  (add-to-list 'auto-mode-alist '("\\.tsx?\\'" . typescript-mode))
  (add-to-list 'auto-mode-alist '("\\.jsx?\\'" . js-mode))
  (add-to-list 'auto-mode-alist '("\\.ya?ml\\'" . yaml-mode))
  (add-to-list 'auto-mode-alist '("\\.json\\'" . json-mode))
  (require 'org)
  )

(defun dotspacemacs/user-config ()
  "Configuration for user code:
This function is called at the very end of Spacemacs startup, after layer
configuration.
Put your configuration code here, except for variables that should be set
before packages are loaded."
  (setq mac-command-modifier 'control)

  ;; Projectile 3.5 dropped the dedicated `helm'/`ivy'/`ido' completion-system
  ;; values: it now treats any `functionp' value as a custom completion
  ;; function.  The Helm layer still sets `projectile-completion-system' to
  ;; the symbol `helm', which is `fboundp', so Projectile calls
  ;; `(helm PROMPT CHOICES)'.  Helm then reads PROMPT as :sources and CHOICES
  ;; as :input and fails with "Error in nil buffer: Initial input should be a
  ;; string or nil".  Use `default' instead; `completing-read' still goes
  ;; through Helm because `helm-mode' is enabled globally.
  (setq projectile-completion-system 'default)

  ;; Fix Magit version conflict with transient (built-in package)
  (setq package-install-upgrade-built-in t)

  ;; jira.el (and nightly magit/forge) need a recent transient.  Emacs 30.2
  ;; bundles transient 0.7.2.2, which breaks jira.el's menus with
  ;; "No applicable method: transient-init-value" (and breaks nightly magit).
  ;; Ensure the ELPA (develop) transient is the one loaded -- and swap it in
  ;; if an old one got loaded first (e.g. by some startup code path before
  ;; package activation finished).
  (when (and (featurep 'transient)
             (version< (or transient-version "0") "0.8"))
    (unload-feature 'transient t))
  (require 'transient)

  ;; Kill all buffers with one key without confirmation
  ;; Excludes special buffers (*Messages*, etc.) and treemacs
  (defun spacemacs/kill-all-buffers-no-prompt ()
    "Kill all user buffers without prompting, excluding *special* buffers and treemacs."
    (interactive)
    (let ((kill-buffer-query-functions nil))
      (dolist (buf (buffer-list))
        (let ((bufname (buffer-name buf)))
          (unless (or (string-prefix-p " " bufname)
                      (string-prefix-p "*" bufname)
                      (string-prefix-p "*Treemacs" bufname))
            (kill-buffer buf))))))

  (spacemacs/set-leader-keys "b K" 'spacemacs/kill-all-buffers-no-prompt)

  ;; C-x C-b: open the SAME bottom drawer as SPC b b (helm-mini) instead of
  ;; the built-in list-buffers, which splits a window next to the current one.
  (global-set-key (kbd "C-x C-b") 'helm-mini)

  ;; If `list-buffers' is still invoked directly (M-x list-buffers), the
  ;; *Buffer List* window opens but is NOT selected (Emacs 30's list-buffers
  ;; uses display-buffer, which never selects the new window), so the cursor
  ;; stays in the original window. Select the *Buffer List* window so the
  ;; cursor lands in it by default.
  (defun my/select-buffer-list-window (&rest _)
    "Select the window showing the *Buffer List* buffer.
The &rest argument ignores the prefix arg that list-buffers passes to
its advice functions."
    (when-let ((buf (get-buffer "*Buffer List*"))
               (win (get-buffer-window buf)))
      (select-window win)))
  (advice-add 'list-buffers :after #'my/select-buffer-list-window)

  ;; Open treemacs automatically on startup
  (treemacs)

  ;; macOS: Home/End keys go to start/end of line in all modes
  (global-set-key (kbd "<home>") #'beginning-of-line)
  (global-set-key (kbd "<end>") #'end-of-line)

  ;; Bind in evil states explicitly to override default behavior
  (with-eval-after-load 'evil-maps
    (define-key evil-insert-state-map (kbd "<home>") #'beginning-of-line)
    (define-key evil-insert-state-map (kbd "<end>") #'end-of-line)
    (define-key evil-emacs-state-map (kbd "<home>") #'beginning-of-line)
    (define-key evil-emacs-state-map (kbd "<end>") #'end-of-line)
    (define-key evil-motion-state-map (kbd "<home>") #'beginning-of-line)
    (define-key evil-motion-state-map (kbd "<end>") #'end-of-line))

  ;; Enable shift-select in org-mode (allows Shift+arrows to select text)
  (setq org-support-shift-select 'always)

  ;; Remove trailing whitespace when saving org files
  (add-hook 'org-mode-hook
            (lambda () (add-hook 'before-save-hook 'delete-trailing-whitespace nil t)))

  ;; Fix Home/End keys in org-mode to go to line start/end, not file top/bottom
  (defun my-org-mode-keys ()
    "Set Home/End to go to line start/end in org-mode."
    (local-set-key (kbd "<home>") #'beginning-of-line)
    (local-set-key (kbd "<end>") #'end-of-line)
    ;; Also set in evil states
    (evil-local-set-key 'insert (kbd "<home>") #'beginning-of-line)
    (evil-local-set-key 'insert (kbd "<end>") #'end-of-line)
    (evil-local-set-key 'normal (kbd "<home>") #'beginning-of-line)
    (evil-local-set-key 'normal (kbd "<end>") #'end-of-line)
    (evil-local-set-key 'emacs (kbd "<home>") #'beginning-of-line)
    (evil-local-set-key 'emacs (kbd "<end>") #'end-of-line))

  (add-hook 'org-mode-hook #'my-org-mode-keys)

  ;; Initialize exec-path-from-shell for nvm support.
  ;; Use a LOGIN but NON-interactive shell (drop the default "-i"): sourcing
  ;; the full interactive ~/.zshrc (nvm, completions, ...) took ~1.3s on every
  ;; startup, while a login-only shell still exposes the PATH we need in
  ;; well under 0.1s. Only import the vars Emacs actually needs.
  (when (memq window-system '(mac ns x))
    (setq exec-path-from-shell-arguments '("-l")
          exec-path-from-shell-variables '("PATH" "MANPATH" "NVM_DIR"))
    (exec-path-from-shell-initialize))

  ;; macOS: only emoji need a fontset hint here. Modeline icons come from
  ;; nerd-icons and render with the "Symbols Nerd Font Mono" font; if they
  ;; look garbled, install that font with `M-x nerd-icons-install-fonts'.
  (set-fontset-font t 'unicode "Apple Color Emoji" nil 'append)

  ;; Magit configuration
  ;; Visit files from Magit in ANOTHER window so the Magit buffer stays open.
  ;;
  ;; This has to be done in the *section* keymaps, not in `magit-status-mode-map'
  ;; / `magit-diff-mode-map'.  Magit hangs `magit-file-section-map' and
  ;; `magit-hunk-section-map' off the section text as a `keymap' text property,
  ;; and that outranks both the major-mode map and Evil's state maps.  So a RET
  ;; binding in the mode map never fires on a file or hunk -- while it *does*
  ;; hijack RET on the branch header, commit lines and section headings, where
  ;; it must stay `magit-visit-ref' / `magit-show-commit' / `magit-diff-unstaged'.
  ;;
  ;; S-<return> keeps evil-collection's same-window visit as an escape hatch.
  (defun my/magit-visit-file-other-window-bindings (&rest _)
    "Bind RET on file/hunk sections to visit the file in another window."
    (define-key magit-file-section-map (kbd "RET")
                #'magit-diff-visit-worktree-file-other-window)
    (define-key magit-hunk-section-map (kbd "RET")
                #'magit-diff-visit-worktree-file-other-window))

  (with-eval-after-load 'magit-diff
    (my/magit-visit-file-other-window-bindings))

  ;; evil-collection-magit rebinds RET in those same section maps from
  ;; `evil-collection-magit-adjust-section-bindings', which runs *after*
  ;; `evil-collection-magit' is provided -- i.e. after any `with-eval-after-load'
  ;; on it.  Re-apply ours once it has had its say.
  (with-eval-after-load 'evil-collection-magit
    (advice-add 'evil-collection-magit-adjust-section-bindings :after
                #'my/magit-visit-file-other-window-bindings)
    (my/magit-visit-file-other-window-bindings))

  ;; LSP configuration
  (setq lsp-enable-hover t
        lsp-enable-snippet-completion t
        lsp-log-io nil  ;; Disable verbose logging
        lsp-print-performance nil
        lsp-lens-enable nil)  ;; Disable code lens for better performance

  ;; Python: use only pyright, aggressively block other servers.
  ;; `lsp-disabled-clients' is the officially supported mechanism, and it is
  ;; the ONLY one needed here -- see the three NOTEs below for lsp-mode
  ;; internals that used to be advised here and were removed on purpose.
  (with-eval-after-load 'lsp-mode
    (setq lsp-warn-no-matched-clients nil
          lsp-disabled-clients '(semgrep-ls ruff-lsp ruff ty-ls pyls pylsp mspyls)
          lsp-log-max nil))  ;; Disable logging to reduce spam

  ;; NOTE: The old `lsp--warn-no-such-client' advice was removed: that function
  ;; does not exist in current lsp-mode, so the advice was dead code.  The
  ;; "servers support current file..." warning is already silenced by
  ;; `lsp-warn-no-matched-clients' set to nil above.

  ;; NOTE: Do NOT advise `lsp--filter-clients'.  In lsp-mode it is a plain
  ;; helper `(lsp--filter-clients PRED)' that returns clients matching a
  ;; predicate -- NOT an advisable "return the client list" hook.  Advising it
  ;; :around (and, in the original code, naming the advice the same as the
  ;; function) clobbered the real definition and caused infinite recursion
  ;; ("Lisp nesting exceeds max-lisp-eval-depth" on buffer revert).

  ;; NOTE: Do NOT advise `lsp-resolve-final-command' either.  The advice that
  ;; used to live here did `(car command)' unconditionally, but that function
  ;; is also called with a *function* as COMMAND -- most clients (ts-ls,
  ;; pyright, ...) pass a thunk so the command is resolved lazily, and
  ;; `(car <closure>)' signalled "wrong-type-argument listp".  Because
  ;; `lsp--server-binary-present?' swallows errors and reports them as
  ;; "server not installed", those clients were dropped from
  ;; `lsp--filter-clients' entirely: no LSP server ever started for
  ;; TS/JS/Vue/Python, even after `lsp-enabled-clients' was fixed.  Unwanted
  ;; servers are blocked by `lsp-disabled-clients' above; no advice on
  ;; lsp-mode internals is needed.

  ;; Fix doom-modeline error with evil states
  (with-eval-after-load 'doom-modeline
    (setq doom-modeline-modal nil))  ;; Disable modal display to prevent void-function error

  ;; Vue/Volar: fix document highlight errors
  (setq lsp-volar-validation-on-save nil
        lsp-modeline-code-actions-enable nil
        lsp-modeline-diagnostics-enable nil
        lsp-headerline-breadcrumb-enable t   ;; VS Code-style breadcrumb: file > class > method
        lsp-enable-symbol-highlighting nil)  ;; Disable auto-highlight to prevent premature requests

  ;; Breadcrumb appearance: show file symbols path, but keep it lightweight.
  (setq lsp-headerline-breadcrumb-icons-enable t
        lsp-headerline-breadcrumb-segments '(project file symbols))

  ;; TypeScript/JavaScript: use each project's own tsserver.
  ;;
  ;; The global `typescript' on this machine is v7.x, and TS7 no longer ships
  ;; a `tsserver' binary (it replaced it with a native server).  lsp-mode's
  ;; ts-ls client resolves the dependency as `(:system "tsserver")', so
  ;; starting LSP in a .ts buffer aborted with:
  ;;   "The package typescript is not installed.  Unable to find tsserver"
  ;; With this option set, lsp-mode runs `require.resolve("typescript")' inside
  ;; the project and hands that lib directory to typescript-language-server
  ;; (here: ace-frontend's pnpm typescript@5.3.3), which is also what you want
  ;; so tsconfig.json plugins are honoured.  Projects without their own
  ;; typescript still fall back to the global one.
  (with-eval-after-load 'lsp-javascript
    (setq lsp-clients-typescript-prefer-use-project-ts-server t))

  ;; Delay before LSP requests (helps on large Vue/TS projects).
  ;;
  ;; NOTE: do NOT `add-to-list' `lsp-enabled-clients' here.  That variable is
  ;; nil by default, and nil means "every client is allowed" -- lsp-mode
  ;; implements it as `(or (null lsp-enabled-clients)
  ;;                        (member (lsp--client-server-id client)
  ;;                                lsp-enabled-clients))'.
  ;; Pushing a single client therefore turned it into an allow-list containing
  ;; exactly that one client, so lsp-mode rejected every other server in every
  ;; buffer ("LSP :: Client ts-ls is not in lsp-enabled-clients") and no LSP
  ;; server ever started -- which is why SPC m g r / SPC m G r were undefined
  ;; everywhere while SPC m g g still worked (that one is bound per major mode
  ;; by core-jump, not by lsp-mode).  Unwanted servers belong in
  ;; `lsp-disabled-clients' (see above); Volar needs no allow-listing.
  (with-eval-after-load 'lsp-mode
    (setq lsp-idle-delay 0.5))  ;; Wait 500ms before sending requests

  ;; vterm configuration - allow terminal keybindings to work
  (with-eval-after-load 'vterm
    ;; Start in char mode (insert state) by default
    (evil-set-initial-state 'vterm-mode 'emacs)

    ;; Make sure these control keys are passed to the terminal
    (define-key vterm-mode-map (kbd "C-k") 'vterm-send-C-k)
    (define-key vterm-mode-map (kbd "C-u") 'vterm-send-C-u)
    (define-key vterm-mode-map (kbd "C-a") 'vterm-send-C-a)
    (define-key vterm-mode-map (kbd "C-e") 'vterm-send-C-e)
    (define-key vterm-mode-map (kbd "C-w") 'vterm-send-C-w)
    (define-key vterm-mode-map (kbd "C-d") 'vterm-send-C-d)
    (define-key vterm-mode-map (kbd "C-r") 'vterm-send-C-r)

    ;; Use C-c C-t to toggle between char mode and copy mode
    (define-key vterm-mode-map (kbd "C-c C-t") 'vterm-copy-mode))

  ;; Tell Emacs which Python to use
  (setq python-shell-interpreter "/Users/Jacob.Cui1/projects/myemacs/.venv/bin/python"
        lsp-pylsp-python-path "/Users/Jacob.Cui1/projects/myemacs/.venv/bin/python"
        lsp-pyright-python-executable "/Users/Jacob.Cui1/projects/myemacs/.venv/bin/python")

  ;; Markdown configuration - use pandoc for better code block rendering.
  ;;
  ;; Mermaid support for `markdown-preview' (SPC m p): markdown-command is a
  ;; pandoc wrapper that adds mermaid only when the document needs it.
  ;;   * mermaid.lua rewrites ```mermaid fences into <div class="mermaid">.
  ;;     Without it pandoc emits <pre class="mermaid"><code>...</code></pre>,
  ;;     and because mermaid's auto-run reads element.innerHTML it receives the
  ;;     literal "<code>" prefix as diagram text and draws its "Syntax error"
  ;;     graphic instead of the diagram.
  ;;   * mermaid-header.html inlines mermaid.js plus mermaid.initialize(...).
  ;;     Inlining (rather than <script src>) is required because
  ;;     markdown-preview opens the HTML from a file:// URL and browsers refuse
  ;;     file:// subresources from a file:// page.
  ;; The wrapper adds both only when a ```mermaid fence is present, so other
  ;; Markdown previews stay small (~8 KB) instead of ~3.5 MB.
  ;;
  ;; The assets themselves live in THIS repo (./mermaid/) and are installed to
  ;; ~/.emacs.d/mermaid/ per laptop by ./deploy-mermaid.sh (setup.sh calls it),
  ;; so a fresh clone previews diagrams with no npm/node install.  The path is
  ;; built at load time - never hard-code /Users/<name>/ here.
  ;;
  ;; Regenerate the header after upgrading mermaid-cli:
  ;;   ./mermaid/build-mermaid-header.sh && ./deploy-mermaid.sh
  (with-eval-after-load 'markdown-mode
    (let ((preview-script (expand-file-name "~/.emacs.d/mermaid/markdown-preview.sh")))
      (if (file-executable-p preview-script)
          (setq markdown-command preview-script)
        (display-warning 'markdown-preview
                         (format "Markdown preview wrapper missing: %s (run ./deploy-mermaid.sh)"
                                 preview-script)
                         :warning))))

  ;; Per-buffer preview width.  The default (44em) lives in
  ;; ~/.emacs.d/mermaid/preview-base.html; `C-c C-c W' (SPC m W) picks another
  ;; width for the current buffer by rewriting the buffer-local
  ;; `markdown-command' to pass `--width=...' to the wrapper, so plain
  ;; `C-c C-c p' / `SPC m p' from then on renders that buffer at that width.
  ;; markdown-mode splits `markdown-command' on whitespace and runs it WITHOUT
  ;; a shell, so the width has to be a single `--width=W' token (no quoting).
  (with-eval-after-load 'markdown-mode
    (defvar-local my/markdown-preview-width nil
      "Column width used by `markdown-preview' in this buffer, e.g. \"52em\".
nil means the default compiled into preview-base.html (44em).")

    (defconst my/markdown-preview-width-presets
      '(("40em - narrow, ~80 characters per line" . "40em")
        ("44em - default, comfortable with tables and code" . "44em")
        ("52em - wide" . "52em")
        ("60em - wider" . "60em")
        ("80em - very wide" . "80em")
        ("none - fill the window" . "none"))
      "Widths offered by `my/markdown-preview-choose-width'.")

    (defun my/markdown-preview-command (&optional width)
      "Return the `markdown-command' value for WIDTH (nil = CSS default)."
      (let ((script (expand-file-name "~/.emacs.d/mermaid/markdown-preview.sh")))
        (if width
            (format "%s --width=%s" script width)
          script)))

    (defun my/markdown-preview--set-width (width)
      "Use WIDTH for this buffer's previews, then preview once."
      (setq my/markdown-preview-width width)
      (if width
          (setq-local markdown-command (my/markdown-preview-command width))
        (kill-local-variable 'markdown-command))
      (markdown-preview))

    (defun my/markdown-preview-choose-width ()
      "Choose the text-column width for `markdown-preview' in this buffer."
      (interactive)
      (let* ((current (or my/markdown-preview-width "44em (default)"))
             (choice (completing-read
                      (format "Preview width [%s]: " current)
                      (append (mapcar #'car my/markdown-preview-width-presets)
                              '("custom..." "default (44em, from preview-base.html)"))
                      nil t)))
        (cond
         ((string-prefix-p "custom" choice)
          (let ((w (read-string "Width (52em, 700px, none): " nil nil
                                (or my/markdown-preview-width "44em"))))
            (unless (string-match-p
                     "\\`\\(none\\|[0-9]+\\(\\.[0-9]+\\)?\\(em\\|rem\\|px\\|ch\\|ex\\|vw\\|vh\\|%\\)?\\)\\'"
                     w)
              (user-error "Invalid width %S - use `none' or e.g. 52em / 700px" w))
            (my/markdown-preview--set-width w)))
         ((string-prefix-p "default" choice)
          (my/markdown-preview--set-width nil))
         (t (my/markdown-preview--set-width
             (cdr (assoc choice my/markdown-preview-width-presets)))))))

    ;; `w' is taken upstream (`markdown-kill-ring-save'), so the capital `W'
    ;; stays free on both the C-c C-c prefix and the SPC m leader.
    (define-key markdown-mode-command-map (kbd "W")
                #'my/markdown-preview-choose-width)
    (spacemacs/set-leader-keys-for-major-mode 'markdown-mode "W"
                                              #'my/markdown-preview-choose-width))

  ;; Mermaid diagram rendering. Uses the `mmdc' CLI (mermaid-cli) installed via
  ;; `npm install -g @mermaid-js/mermaid-cli'. exec-path-from-shell (above) puts
  ;; the nvm bin dir on PATH so Emacs can find mmdc.
  (with-eval-after-load 'mermaid-mode
    ;; mmdc sits under a version-pinned nvm path that differs per laptop, so
    ;; resolve it from PATH (exec-path-from-shell has already imported the nvm
    ;; bin dir) and keep the old absolute path only as a fallback.
    (setq mermaid-mmdc-location
          (or (executable-find "mmdc")
              (expand-file-name "~/.nvm/versions/node/v24.13.1/bin/mmdc")))
    ;; Render output as SVG (crisper than the default PNG).
    (setq mermaid-output-format ".svg"))

  ;; In markdown buffers, render the ```mermaid``` block at point to an image
  ;; and open it. `C-c C-c m' extracts the fenced block, runs mmdc, opens result.
  (with-eval-after-load 'markdown-mode
    (defun my/markdown-render-mermaid-at-point ()
      "Render the fenced ```mermaid``` code block at point via mmdc and open it."
      (interactive)
      (require 'mermaid-mode)
      (save-excursion
        (let* ((lang (markdown-code-block-lang)))
          (unless (and lang (string-match-p "mermaid" lang))
            (user-error "Point is not inside a ```mermaid``` block"))
          (let* ((bounds (markdown-get-enclosing-fenced-block-construct))
                 ;; bounds is (begin lang-line-end code-begin code-end end ...)
                 (code-beg (save-excursion (goto-char (nth 0 bounds))
                                           (forward-line 1) (point)))
                 (code-end (save-excursion (goto-char (nth 1 bounds))
                                           (forward-line 0) (point)))
                 (code (buffer-substring-no-properties code-beg code-end))
                 (tmp-in (make-temp-file "mermaid-" nil ".mmd" code))
                 (out (concat (file-name-sans-extension tmp-in)
                              (or (bound-and-true-p mermaid-output-format) ".svg")))
                 (mmdc (or (bound-and-true-p mermaid-mmdc-location) "mmdc")))
            (message "Rendering mermaid with %s ..." mmdc)
            (if (zerop (call-process mmdc nil "*mermaid*" nil "-i" tmp-in "-o" out))
                (find-file-other-window out)
              (pop-to-buffer "*mermaid*")
              (user-error "mmdc failed; see *mermaid* buffer"))))))
    (define-key markdown-mode-map (kbd "C-c C-c m")
                #'my/markdown-render-mermaid-at-point))

  ;; JSON mode configuration - use Tab to expand/fold in tree view
  ;; NOTE: Do NOT advise `forward-button' globally. It is a core function
  ;; used throughout Emacs (magit, help, treemacs, redisplay timers, ...),
  ;; and calling `widget-button-press' from inside that advice can re-enter
  ;; `forward-button', causing infinite recursion
  ;; ("Lisp nesting exceeds max-lisp-eval-depth", often from a timer on
  ;; buffer revert). Instead, bind Tab locally only in widget buffers.
  (defun my-json-tree-tab (&optional n)
    "In JSON/widget tree buffers: press the widget at point, else navigate."
    (interactive "p")
    (if (or (get-char-property (point) 'button)
            (get-char-property (point) 'widget)
            (widget-at (point)))
        (widget-button-press (point))
      (forward-button (or n 1))))

  (with-eval-after-load 'json-mode
    (add-hook 'json-mode-hook
              (lambda ()
                (local-set-key (kbd "TAB") #'my-json-tree-tab))))

  ;; SQL mode configuration - MS SQL Server + LSP
  ;; Load SQL mode immediately so connections are available
  (require 'sql)

  ;; Helper function to get password from authinfo
  (defun my-sql-get-password (host port user)
    "Get password from ~/.authinfo or ~/.authinfo.gpg"
    (require 'auth-source)
    (let ((auth-info (auth-source-search :host host
                                         :port port
                                         :user user
                                         :require '(:secret))))
      (if auth-info
          (funcall (plist-get (car auth-info) :secret))
        nil)))

  ;; Define saved SQL connections - MUST be outside with-eval-after-load
  ;; Usage: M-x sql-connect RET connection-name RET
  ;; Passwords are stored in ~/.authinfo or ~/.authinfo.gpg
  ;; Note: sql-password uses a lambda so password is fetched at CONNECT time, not config load time
  (setq sql-connection-alist
        '((my-mssql-local
           (sql-product 'ms)
           (sql-server "localhost,1433")
           (sql-user "sa")
           (sql-database "master")
           (sql-password (lambda () (my-sql-get-password "localhost" "1433" "sa"))))

          (edchat-azure-dev
           (sql-product 'ms)
           (sql-server "nswedu-dev-da-edchat-default-sql.database.windows.net,1433")
           (sql-user "edchatapi")
           (sql-database "nswedu-dev-da-edchat-default-sqldb")
           (sql-password (lambda () (my-sql-get-password "nswedu-dev-da-edchat-default-sql.database.windows.net" "1433" "edchatapi"))))

          ;; Add more connections here:
          ;; (my-mssql-prod
          ;;  (sql-product 'ms)
          ;;  (sql-server "prod-server,1433")
          ;;  (sql-user "myuser")
          ;;  (sql-database "mydb")
          ;;  (sql-password (my-sql-get-password "prod-server" "1433" "myuser")))
          ))

  (with-eval-after-load 'sql
    ;; Set default port to 1433
    (setq sql-port 1433)
    ;; Use sqlcmd instead of osql (osql is not available on macOS)
    (setq sql-ms-program "sqlcmd")
    ;; sqlcmd options: -S server -U user -P password -d database
    ;;(setq sql-ms-options '("-S" "localhost,1433"))

    ;; Auto-append the MS SQL batch terminator (GO) to every statement
    ;; sent with C-c C-c / sql-send-*. Without GO, sqlcmd only queues the
    ;; text and never executes it (you'd just see "Process mark set").
    ;; `t' uses the product's terminator (for `ms' this is GO); it is not
    ;; added again if your text already ends with GO.
    (setq sql-send-terminator t)

    ;; Keep one result row on one line.
    ;;
    ;; Two separate things fold the output of a wide SELECT.  First sqlcmd
    ;; itself: sql.el's default `sql-ms-options' is ("-w" "300" "-n"), so
    ;; sqlcmd hard-wraps every row at 300 characters before Emacs ever sees
    ;; it -- those are real newlines in the buffer, not continuation lines.
    ;; Second, sqlcmd pads every column out to the column's *declared* width,
    ;; so a single nvarchar(4000) title makes every row thousands of
    ;; characters wide even when the values are short.
    ;;
    ;;   -w 65535  sqlcmd's maximum line size, i.e. no hard wrapping
    ;;   -y 40     display width for variable-length types (nvarchar(max),
    ;;             varchar(max), text, xml)
    ;;   -Y 40     display width for fixed-length types (char, nchar,
    ;;             varchar(n), nvarchar(n)) -- this is what kills the padding
    ;;
    ;; Values are truncated for display only; raise 40 if you need to see
    ;; more of a column.  Takes effect on the next `sql-connect'.
    (setq sql-ms-options '("-w" "65535" "-y" "40" "-Y" "40" "-n")))

  ;; ...and don't let Emacs soft-wrap the rows either.  Scroll horizontally
  ;; instead: `zl'/`zh' in evil normal state, or C-x < / C-x >.
  (add-hook 'sql-interactive-mode-hook
            (lambda ()
              (setq-local truncate-lines t)))

  ;; LSP for SQL - enable sqls language server
  (with-eval-after-load 'lsp-mode
    (require 'lsp-sqls nil t)
    ;; Enable LSP in SQL mode
    (add-hook 'sql-mode-hook #'lsp-deferred)

    ;; sqls configuration
    ;; Install sqls with: go install github.com/sqls-server/sqls@latest
    ;; Or on macOS: brew install sqls
    (setq lsp-sqls-server (executable-find "sqls"))

    ;; Connection configuration for sqls
    ;; Configure in ~/.config/sqls/config.yml instead
    (setq lsp-sqls-workspace-config-path nil))

  ;; Persist kill-ring across Emacs sessions
  (savehist-mode 1)
  (setq savehist-additional-variables '(kill-ring search-ring regexp-search-ring)
        savehist-file "~/.emacs.d/.savehist"
        kill-ring-max 200                  ;; Keep more items in kill ring
        savehist-save-minibuffer-history t)

  ;; SQL configuration is defined inline above (sql-connection-alist,
  ;; my-sql-get-password, sqlcmd, and the sqls LSP hookup). The old
  ;; sql-init-simple.el load-file was removed as that file no longer exists
  ;; and its setup is fully covered here.

  ;; Fast viewport scroll (like mouse wheel): move the WINDOW N lines while
  ;; keeping the cursor at the same screen position. Default step = 6 lines.
  ;; C-e / C-y (evil-scroll-line-up/down) only move 1 line and have no step var,
  ;; so these wrappers give a bigger, mouse-wheel-like jump.
  (defvar my-scroll-fast-lines 6
    "Number of lines the fast scroll commands move per keypress.")

  (defun my-scroll-fast-up (&optional n)
    "Scroll text UP (window shows later lines) by N lines (default `my-scroll-fast-lines')."
    (interactive "P")
    (scroll-up (if n (prefix-numeric-value n) my-scroll-fast-lines)))

  (defun my-scroll-fast-down (&optional n)
    "Scroll text DOWN (window shows earlier lines) by N lines (default `my-scroll-fast-lines')."
    (interactive "P")
    (scroll-down (if n (prefix-numeric-value n) my-scroll-fast-lines)))

  ;; Keep the cursor at the same screen position across these scrolls, and
  ;; allow the window to reach the very top/bottom of the buffer.
  (setq scroll-preserve-screen-position t
        scroll-error-top-bottom t)

  ;; Bind Cmd/Meta Up/Down (Command = Meta per ns-command-modifier below).
  ;; Global so it works in every evil state and non-evil buffers alike.
  (global-set-key (kbd "M-<up>")   #'my-scroll-fast-down) ;; show earlier lines
  (global-set-key (kbd "M-<down>") #'my-scroll-fast-up)   ;; show later lines
  ;; Cmd-p / Cmd-n are aliases for Cmd-Up / Cmd-Down: same few-line page scroll.
  (global-set-key (kbd "M-p")      #'my-scroll-fast-down) ;; same as Cmd-Up
  (global-set-key (kbd "M-n")      #'my-scroll-fast-up)   ;; same as Cmd-Down

  ;; Also bind in evil normal/visual/motion so nothing shadows them there.
  (with-eval-after-load 'evil
    (dolist (map (list evil-normal-state-map
                       evil-visual-state-map
                       evil-motion-state-map))
      (define-key map (kbd "M-<up>")   #'my-scroll-fast-down)
      (define-key map (kbd "M-<down>") #'my-scroll-fast-up)
      (define-key map (kbd "M-p")      #'my-scroll-fast-down)
      (define-key map (kbd "M-n")      #'my-scroll-fast-up)))

  ;; Cmd-p / Cmd-n vs. evil-mc (multiple cursors).
  ;; evil-mc is auto-enabled in prog/text modes and binds Cmd-n/Cmd-p in its
  ;; OWN normal/visual *auxiliary* keymaps.  Evil consults auxiliary keymaps
  ;; BEFORE `evil-normal-state-map' and before the global map, so in a file
  ;; buffer Cmd-n quietly made a new multi-cursor instead of scrolling.  That
  ;; is exactly why these keys appeared to work only in the treemacs buffer:
  ;; treemacs is not in evil normal state, so evil-mc's binding never applied.
  ;; Re-assert the scroll bindings inside evil-mc's keymap so they win there.
  (with-eval-after-load 'evil-mc
    (when (boundp 'evil-mc-key-map)
      (evil-define-key* '(normal visual) evil-mc-key-map
        (kbd "M-p") #'my-scroll-fast-down
        (kbd "M-n") #'my-scroll-fast-up)
      ;; Don't silently lose evil-mc: `evil-mc-make-and-goto-next-cursor' and
      ;; `...-prev-cursor' are bound ONLY on Cmd-n/Cmd-p (Spacemacs' `g r n' /
      ;; `g r p' are the different skip-and-goto commands), so park them on
      ;; Cmd-Shift-n / Cmd-Shift-p.  Delete this block if you don't want them.
      (evil-define-key* '(normal visual) evil-mc-key-map
        (kbd "M-N") #'evil-mc-make-and-goto-next-cursor
        (kbd "M-P") #'evil-mc-make-and-goto-prev-cursor)
      (evil-normalize-keymaps)))

  ;; DSH Emacs plugin (DeepSeek Harness client) — see ~/projects/dh-plugin-emacs/README.md
  ;; Guarded so the config still loads on machines without the plugin checkout.
  (let ((dsh-plugin-dir (expand-file-name "~/projects/dh-plugin-emacs")))
    (when (file-directory-p dsh-plugin-dir)
      (add-to-list 'load-path dsh-plugin-dir)
      (require 'dsh-emacs)               ;; core: connection + conversation
      (require 'dsh-emacs-conversation)  ;; conversation buffer rendering
      (require 'dsh-emacs-bridge)        ;; session management (list/resume/archive/history)
      (require 'dsh-emacs-treemacs)      ;; left-side session/workspace tree (needs treemacs)
      ;; Point at the checkouts (defaults, made explicit)
      (setq dsh-emacs-project-root "~/projects/dh-plugin-emacs"
            dsh-emacs-harness-repo "~/projects/deepseek-harness")))

  ;; ============================================================
  ;; Modern IDE project-management stack
  ;; ============================================================

  ;; --- diff-hl: GitLens-style change markers in the fringe ---
  ;; Shows added/changed/removed lines beside the buffer, updated live
  ;; and synced with Magit commits/stages.
  ;; Guarded so a not-yet-installed diff-hl cannot abort the rest of
  ;; user-config (which would make later keybindings like SPC g o undefined).
  (when (require 'diff-hl nil t)
    (setq diff-hl-draw-borders nil)
    (global-diff-hl-mode)
    (diff-hl-flydiff-mode)             ;; update markers live (no save needed)
    (with-eval-after-load 'magit
      (add-hook 'magit-pre-refresh-hook  #'diff-hl-magit-pre-refresh)
      (add-hook 'magit-post-refresh-hook #'diff-hl-magit-post-refresh))
    ;; Also show diff-hl markers in dired/treemacs-style buffers.
    (add-hook 'dired-mode-hook #'diff-hl-dired-mode))

  ;; --- blamer: GitLens-style inline blame for the current line ---
  ;; Greyed-out "author, time ago * commit message" at end of line.
  (with-eval-after-load 'blamer
    (setq blamer-idle-time 0.4
          blamer-min-offset 6
          blamer-author-formatter " %s "
          blamer-datetime-formatter "(%s)"
          blamer-commit-formatter " * %s"
          blamer-max-commit-message-length 60)
    (custom-set-faces
     '(blamer-face ((t :foreground "#7a88cf" :italic t)))))
  ;; Toggle inline blame with SPC g b (blame is off by default; flip on demand).
  (spacemacs/set-leader-keys "g B" 'blamer-mode)
  ;; Show full commit info popup for line under point.
  (spacemacs/set-leader-keys "g I" 'blamer-show-commit-info)

  ;; --- blamer: open commit / PR in the browser from a hash ---
  ;; blamer shows the commit hash but not a URL. These helpers turn the
  ;; hash under the current line into the right web URL for your git host,
  ;; so you can find the PR.  Supports Azure DevOps (dev.azure.com),
  ;; GitHub, GitLab and Bitbucket.

  (defun my/git-remote-info ()
    "Return a plist describing this repo's `origin' remote, or nil.
Keys:
  :type      one of azure github gitlab bitbucket generic
  :web-base  https base URL of the repository (no trailing slash)
Azure DevOps repos use `.../_git/REPO' as their web base."
    (let ((remote (string-trim
                   (or (ignore-errors
                         (car (process-lines "git" "config" "--get"
                                             "remote.origin.url")))
                       ""))))
      (cond
       ((string-empty-p remote) nil)

       ;; ---- Azure DevOps ----
       ;; SSH v3: git@ssh.dev.azure.com:v3/ORG/PROJECT/REPO
       ((string-match "\\`git@ssh\\.dev\\.azure\\.com:v3/\\([^/]+\\)/\\(.+\\)/\\([^/]+?\\)\\(?:\\.git\\)?/?\\'" remote)
        (list :type 'azure
              :web-base (format "https://dev.azure.com/%s/%s/_git/%s"
                                (match-string 1 remote)
                                (match-string 2 remote)
                                (match-string 3 remote))))
       ;; HTTPS: https://ORG@dev.azure.com/ORG/PROJECT/_git/REPO
       ((string-match "\\`https://\\(?:[^@/]+@\\)?dev\\.azure\\.com/\\([^/]+\\)/\\(.+\\)/_git/\\([^/]+?\\)\\(?:\\.git\\)?/?\\'" remote)
        (list :type 'azure
              :web-base (format "https://dev.azure.com/%s/%s/_git/%s"
                                (match-string 1 remote)
                                (match-string 2 remote)
                                (match-string 3 remote))))
       ;; Legacy: https://ORG.visualstudio.com/PROJECT/_git/REPO
       ((string-match "\\`https://\\([^.]+\\)\\.visualstudio\\.com/\\(.+\\)/_git/\\([^/]+?\\)\\(?:\\.git\\)?/?\\'" remote)
        (list :type 'azure
              :web-base (format "https://dev.azure.com/%s/%s/_git/%s"
                                (match-string 1 remote)
                                (match-string 2 remote)
                                (match-string 3 remote))))

       ;; ---- Generic SSH: git@host:owner/repo(.git) ----
       ((string-match "\\`[^@]+@\\([^:]+\\):\\(.+?\\)\\(?:\\.git\\)?/?\\'" remote)
        (my/git-remote-info--classify (match-string 1 remote)
                                      (format "https://%s/%s"
                                              (match-string 1 remote)
                                              (match-string 2 remote))))
       ;; ---- Generic ssh:// or https:// ----
       ((string-match "\\`\\(?:ssh\\|https?\\)://\\(?:[^@/]+@\\)?\\([^/]+\\)/\\(.+?\\)\\(?:\\.git\\)?/?\\'" remote)
        (my/git-remote-info--classify (match-string 1 remote)
                                      (format "https://%s/%s"
                                              (match-string 1 remote)
                                              (match-string 2 remote))))
       (t nil))))

  (defun my/git-remote-info--classify (host web-base)
    "Build a remote-info plist for a non-Azure HOST with WEB-BASE."
    (list :type (cond
                 ((string-match-p "github" host) 'github)
                 ((string-match-p "gitlab" host) 'gitlab)
                 ((string-match-p "bitbucket" host) 'bitbucket)
                 (t 'generic))
          :web-base web-base))

  (defun my/git-remote-web-base ()
    "Return just the web base URL of `origin', or nil."
    (plist-get (my/git-remote-info) :web-base))

  (defun my/commit-url (info hash)
    "Return the commit web URL for HASH given remote INFO plist."
    (let ((base (plist-get info :web-base)))
      (pcase (plist-get info :type)
        ;; Azure DevOps: .../_git/REPO/commit/HASH
        ('azure (format "%s/commit/%s" base hash))
        ;; Bitbucket uses /commits/ (plural)
        ('bitbucket (format "%s/commits/%s" base hash))
        ;; GitHub / GitLab / generic
        (_ (format "%s/commit/%s" base hash)))))

  (defun my/pr-for-commit-url (info hash)
    "Return a URL that shows the PR(s) for HASH, when the host supports it.
Azure DevOps has a direct \"pull requests for this commit\" view."
    (pcase (plist-get info :type)
      ('azure (format "%s/commit/%s?_a=pullrequests"
                      (plist-get info :web-base) hash))
      (_ nil)))

  (defun my/commit-hash-at-line ()
    "Return the commit hash that last touched the current line, or nil.
Uncommitted lines (all-zero hash) return nil."
    (let* ((file (buffer-file-name))
           (line (line-number-at-pos)))
      (when file
        (let ((hash (ignore-errors
                      (with-temp-buffer
                        (when (zerop (call-process
                                      "git" nil t nil "blame" "-L"
                                      (format "%d,%d" line line)
                                      "-l" "-s" "--" file))
                          (goto-char (point-min))
                          (when (looking-at "\\^?\\([0-9a-f]\\{7,40\\}\\)")
                            (match-string 1)))))))
          (when (and hash (not (string-match-p "\\`0+\\'" hash)))
            hash)))))

  (defun my/blamer-browse-commit ()
    "Open the commit web page for the line under point.
On Azure DevOps, GitHub, etc. the commit page links its pull request."
    (interactive)
    (let ((info (my/git-remote-info))
          (hash (my/commit-hash-at-line)))
      (cond
       ((not info) (user-error "No usable/recognized git origin remote"))
       ((not hash) (user-error "No committed hash for this line (uncommitted?)"))
       (t (browse-url (my/commit-url info hash))
          (message "Opening commit %s (%s)"
                   (substring hash 0 (min 8 (length hash)))
                   (plist-get info :type))))))

  (defun my/blamer-browse-pr ()
    "Open the pull request(s) for the commit under point.
Azure DevOps: opens the built-in \"pull requests for this commit\" view.
GitHub (with authenticated `gh' CLI): jumps straight to the PR.
Otherwise falls back to the commit page, which links the PR."
    (interactive)
    (let ((info (my/git-remote-info))
          (hash (my/commit-hash-at-line)))
      (unless info (user-error "No usable/recognized git origin remote"))
      (unless hash (user-error "No committed hash for this line (uncommitted?)"))
      (pcase (plist-get info :type)
        ;; Azure DevOps: direct "PRs for this commit" URL, no CLI needed.
        ('azure
         (browse-url (my/pr-for-commit-url info hash))
         (message "Opening PRs for commit %s"
                  (substring hash 0 (min 8 (length hash)))))
        ;; GitHub: use gh CLI if available; else fall back to commit page.
        ('github
         (if (executable-find "gh")
             (let ((url (string-trim
                         (with-temp-buffer
                           (call-process "gh" nil t nil "pr" "list"
                                         "--state" "all" "--search" hash
                                         "--json" "url" "--jq" ".[0].url // empty")
                           (buffer-string)))))
               (if (string-empty-p url)
                   (progn (message "No PR found — opening commit page")
                          (my/blamer-browse-commit))
                 (browse-url url)
                 (message "Opening PR %s" url)))
           (message "gh CLI not installed — opening commit page")
           (my/blamer-browse-commit)))
        ;; Everyone else: commit page links the PR/MR.
        (_ (my/blamer-browse-commit)))))

  ;; Keybindings: SPC g o = open commit page,
  ;;              SPC g O = open the PR(s) for this commit.
  (spacemacs/set-leader-keys "g o" 'my/blamer-browse-commit)
  (spacemacs/set-leader-keys "g O" 'my/blamer-browse-pr)

  ;; Same git actions exposed as a menu under the user-reserved SPC o prefix
  ;; (`oc' is the Claude Code menu from the claude-code layer; `og' is free).
  (spacemacs/declare-prefix "og" "git")
  (spacemacs/set-leader-keys
    "ogo" 'my/blamer-browse-commit      ;; open commit web page for this line
    "ogO" 'my/blamer-browse-pr          ;; open the PR(s) for this commit
    "ogs" 'magit-status                 ;; magit status
    "ogc" 'magit-commit                 ;; commit (magit)
    "ogl" 'magit-log-current)           ;; log for the current branch

  ;; Magit menu under the same user-reserved SPC o prefix.
  ;; In any Magit buffer (magit-status, magit-log, magit-diff, ...):
  ;;   SPC o m 1/2/3/4 -> show every section up to level 1/2/3/4 ("-all").
  ;;   SPC o m 3       -> `magit-section-show-level-3-all'.
  ;; The plain `1'..`4' keys in a Magit buffer only expand the *surrounding*
  ;; sections; these "-all" commands act on the whole buffer.
  (spacemacs/declare-prefix "om" "magit")
  (spacemacs/set-leader-keys
    "om1" 'magit-section-show-level-1-all
    "om2" 'magit-section-show-level-2-all
    "om3" 'magit-section-show-level-3-all
    "om4" 'magit-section-show-level-4-all
    "oms" 'magit-status                 ;; magit status
    "omc" 'magit-commit                 ;; commit (magit)
    "oml" 'magit-log-current)           ;; log for the current branch

  ;; Make the inline blame text itself clickable:
  ;;   left click  -> open commit page (links the PR)
  ;;   right click -> copy the commit hash
  (with-eval-after-load 'blamer
    (setq blamer-bindings
          '(("<mouse-1>" . (lambda (commit-info)
                             (let ((info (my/git-remote-info))
                                   (hash (plist-get commit-info :commit-hash)))
                               (when (and info hash)
                                 (browse-url (my/commit-url info hash))))))
            ("<mouse-3>" . (lambda (commit-info)
                             (let ((hash (plist-get commit-info :commit-hash)))
                               (when hash
                                 (kill-new hash)
                                 (message "Copied commit hash: %s" hash))))))))

  ;; --- breadcrumb.el: buffer-wide project/path breadcrumb ---
  ;; Complements lsp-headerline breadcrumb; works even in non-LSP buffers.
  (with-eval-after-load 'breadcrumb
    (setq breadcrumb-project-max-length 0.5
          breadcrumb-imenu-max-length 0.5))
  ;; Toggle project+imenu breadcrumb header with SPC t B.
  (when (fboundp 'breadcrumb-mode)
    (spacemacs/set-leader-keys "t B" 'breadcrumb-mode))

  ;; --- Outline side window: classes/functions of the focused file ---
  ;;
  ;; A right-hand side window that lists the current file's imenu entries
  ;; (classes, functions, methods, variables) and rebuilds itself whenever the
  ;; focused window switches to another file.  lsp-ui-imenu does the
  ;; rendering; imenu supplies the entries, so LSP buffers use document
  ;; symbols from pyright/tsserver/Volar/sqls while plain major modes
  ;; (emacs-lisp, org, python without LSP, ...) use their own imenu index.
  ;;
  ;; SPC t O       toggle the outline window (once open it stays open)
  ;; SPC m g M     Spacemacs' existing lsp-ui-imenu command
  ;;
  ;; The side window is dedicated, so file/buffer switching never reuses it.
  (defconst my/outline-buffer-name "*lsp-ui-imenu*")

  (defvar my/outline-refresh-timer nil
    "Pending debounce timer used by my/outline--refresh.")

  (defun my/outline--refresh ()
    "Rebuild the outline window from the selected window's buffer."
    (setq my/outline-refresh-timer nil)
    (let ((buf (window-buffer (selected-window))))
      (when (and (get-buffer-window my/outline-buffer-name t)
                 (not (window-minibuffer-p))
                 (not (eq buf (get-buffer my/outline-buffer-name)))
                 (buffer-file-name buf)
                 (fboundp 'lsp-ui-imenu--refresh))
        (with-current-buffer buf
          ;; Buffers without an imenu index (dired, *Messages*, ...) must not
          ;; raise from a redisplay hook; keep the last good outline instead.
          (condition-case nil
              (lsp-ui-imenu--refresh)
            (error nil))))))

  (defun my/outline--schedule-refresh (&rest _)
    "Debounce an outline refresh after focus or buffer changes.
Added to window-selection-change-functions and
window-buffer-change-functions; these run during redisplay, hence the
timer instead of doing the (possibly LSP-backed) imenu scan inline."
    (when (and (get-buffer-window my/outline-buffer-name t)
               (not (window-minibuffer-p))
               (not (timerp my/outline-refresh-timer)))
      (setq my/outline-refresh-timer
            (run-at-time 0.1 nil #'my/outline--refresh))))

  (defun my/outline--target-buffer ()
    "Return the buffer the outline should describe.
The current buffer when it visits a file; otherwise the most recently used
file buffer (e.g. when focus is in the treemacs window)."
    (or (and (buffer-file-name) (current-buffer))
        (catch 'file-buffer
          (dolist (buf (buffer-list))
            (when (and (buffer-file-name buf)
                       (not (eq buf (get-buffer my/outline-buffer-name))))
              (throw 'file-buffer buf))))))

  (defun my/outline-open ()
    "Show the outline side window for the current or most recent file.
Focus stays in the current window."
    (interactive)
    (require 'lsp-ui-imenu nil t)
    (unless (get-buffer-window my/outline-buffer-name t)
      (let ((buf (my/outline--target-buffer)))
        (cond
         ((null buf)
          (message "Outline: open a file buffer first"))
         (t
          (save-selected-window
            (with-current-buffer buf
              (condition-case err
                  (lsp-ui-imenu)
                (error
                 (message "Outline unavailable for %s: %s"
                          (buffer-name buf)
                          (error-message-string err)))))))))))

  (defun my/outline-close ()
    "Hide the outline side window, remembering its current width.
The next `my/outline-open' reuses that width instead of resetting to 34."
    (interactive)
    (when-let ((win (get-buffer-window my/outline-buffer-name t)))
      (setq lsp-ui-imenu-window-width (window-width win))
      (with-selected-window win
        (lsp-ui-imenu--kill))))

  (defun my/outline-toggle ()
    "Toggle the outline side window."
    (interactive)
    (if (get-buffer-window my/outline-buffer-name t)
        (my/outline-close)
      (my/outline-open)))

  ;; Right side, 34 columns to start, resizable with the usual window commands
  ;; (C-x { / C-x }, or drag the divider); the width last used is remembered on
  ;; close.  The package's own auto-refresh re-renders on every keystroke, which
  ;; is needless here because we refresh on focus change.
  (with-eval-after-load 'lsp-ui-imenu
    (setq lsp-ui-imenu-buffer-position 'right
          lsp-ui-imenu-window-width 34
          lsp-ui-imenu-window-fix-width nil
          lsp-ui-imenu-auto-refresh nil))

  (add-hook 'window-selection-change-functions #'my/outline--schedule-refresh)
  (add-hook 'window-buffer-change-functions #'my/outline--schedule-refresh)
  (spacemacs/set-leader-keys "t O" #'my/outline-toggle)

  ;; --- consult / consult-lsp: fast symbol & method navigation ---
  ;; These work fine alongside Helm; they add extra jump commands.
  (with-eval-after-load 'lsp-mode
    (spacemacs/set-leader-keys-for-major-mode 'lsp-mode
      "gS" 'consult-lsp-symbols          ;; workspace-wide symbol search
      "gF" 'consult-lsp-file-symbols     ;; symbols/methods in current file
      "gE" 'consult-lsp-diagnostics))    ;; project diagnostics/errors
  ;; consult-line / consult-imenu are handy globally for method jumping.
  (global-set-key (kbd "M-i") 'consult-imenu)     ;; jump to method/function in file
  (global-set-key (kbd "M-I") 'consult-imenu-multi) ;; across open buffers

  ;; --- project content search (SPC /) : also search hidden directories ---
  ;;
  ;; SPC / runs `spacemacs/helm-project-smart-do-search', which picks the first
  ;; installed tool from `dotspacemacs-search-tools' (rg here) and ends up in
  ;; `spacemacs/helm-files-do-rg'.  That function let-binds
  ;; `helm-ag-base-command' to
  ;;   "rg --smart-case --no-heading --color=never --line-number"
  ;; and calls `helm-do-ag'.
  ;;
  ;; ripgrep skips hidden files and directories unless told otherwise, so
  ;; dot-directories such as `.claude/' and `.mochiko/' were never searched.
  ;; Appending "--hidden" fixes that; "--glob=!.git" keeps ripgrep out of the
  ;; `.git' object store, which "--hidden" would otherwise descend into.
  ;;
  ;; This is advice rather than a global `helm-ag-command-option' because that
  ;; variable is shared with the `ag'-backed commands (SPC s a *), and ag does
  ;; not understand ripgrep's `--glob' flag.  The prefix check confines the
  ;; extra options to ripgrep, so those ag commands stay byte-for-byte as they
  ;; were.  Covers SPC /, SPC s p, SPC s f, SPC s d and the SPC s r * family.
  ;;
  ;; No `with-eval-after-load' wrapper on purpose: `advice-add' creates forward
  ;; advice, so this works whether helm-ag is already loaded (SPC f e R on a
  ;; live session) or loads later (fresh startup).  Re-adding the same named
  ;; advice is a no-op, so repeated reloads stay clean.
  (defun my/helm-ag-rg-include-hidden (orig this-file)
    "Let ripgrep-backed helm searches see hidden files, but never `.git'."
    (if (and (boundp 'helm-ag-base-command)
             (stringp helm-ag-base-command)
             (string-prefix-p "rg" helm-ag-base-command))
        (let ((helm-ag-command-option
               (concat (or helm-ag-command-option "")
                       " --hidden --glob=!.git")))
          (funcall orig this-file))
      (funcall orig this-file)))
  (advice-add 'helm-ag--construct-command
              :around #'my/helm-ag-rg-include-hidden)

  ;; --- SPC * : fix helm/spacemacs `thing-at-point' wrapper arity ---
  ;;
  ;; `spacemacs//helm-do-ag-region-or-symbol' (in
  ;; layers/+completion/helm/funcs.el) temporarily replaces `thing-at-point'
  ;; with a ONE-argument lambda so the search default prefers the active
  ;; region.  Current helm-core calls `(thing-at-point THING NO-PROPERTIES)'
  ;; with two arguments, so SPC * aborts with:
  ;;
  ;;   helm--thing-at-point: Wrong number of arguments:
  ;;   #[(thing) ((let ((res ... (this-fn thing)))) ...)], 2
  ;;
  ;; Upstream Spacemacs (checked on develop) still has the one-argument
  ;; wrapper.  Redefine the helper with the extra arguments forwarded to the
  ;; real `thing-at-point'.  user-config runs after every enabled layer's
  ;; funcs.el, so this override wins on each startup and on SPC f e R; drop
  ;; the block once Spacemacs forwards the arguments itself.
  (defun spacemacs//helm-do-ag-region-or-symbol (func &optional dir)
    "Search with `ag' with a default input."
    (require 'helm-ag)
    (let ((orig-thing-at-point (symbol-function 'thing-at-point)))
      (cl-letf (((symbol-value 'helm-ag-insert-at-point) 'symbol)
                ;; make thing-at-point choosing the active region first
                ((symbol-function 'thing-at-point)
                 (lambda (thing &rest args)
                   (let ((res (if (region-active-p)
                                  (buffer-substring-no-properties
                                   (region-beginning) (region-end))
                                (apply orig-thing-at-point thing args))))
                     (when res (rxt-quote-pcre res))))))
        (funcall func dir))))

  ;; --- dumb-jump: go-to-definition fallback (no LSP required) ---
  ;;
  ;; Why this block is more than a plain `add-hook':
  ;;
  ;; `SPC m g g' runs `spacemacs/jump-to-definition', which walks
  ;; `spacemacs//get-jump-handlers'.  With no LSP server attached, the only
  ;; handler is `evil-goto-definition' -> `evil-goto-definition-xref' ->
  ;; `xref-find-definitions', i.e. whichever backend `xref-find-backend'
  ;; picks from `xref-backend-functions' (first match wins).
  ;;
  ;; xref.el itself appends `etags--xref-backend' to that hook, and that
  ;; backend unconditionally returns `etags' -- it claims every buffer even
  ;; when no TAGS file exists.  Whenever it sits ahead of dumb-jump, xref
  ;; dispatches to etags, which then prompts "Visit tags table (default
  ;; TAGS):".  That prompt is the bug; we never want a TAGS file.
  ;;
  ;; The old `(add-hook 'xref-backend-functions #'dumb-jump-xref-activate)'
  ;; here was a silent no-op: the spacemacs-misc layer already added the very
  ;; same function at depth 90, and `add-hook' only reorders an entry that is
  ;; not already present.  So dumb-jump stayed pinned *after* etags and never
  ;; ran.  Depth -100 below is what actually moves it to the front.
  (with-eval-after-load 'dumb-jump
    (setq dumb-jump-selector 'completing-read
          dumb-jump-force-searcher 'rg))

  ;; 1. Put dumb-jump at the front of the global hook.  `remove-hook' first so
  ;;    this re-seats the entry the spacemacs-misc layer already added (see
  ;;    above); depth -100 then keeps it ahead of etags.  lsp-mode adds
  ;;    `lsp--xref-backend' buffer-locally, and buffer-local hook entries run
  ;;    before global ones, so LSP still wins wherever a server is attached.
  (remove-hook 'xref-backend-functions #'dumb-jump-xref-activate)
  (add-hook 'xref-backend-functions #'dumb-jump-xref-activate -100)

  ;; 2. Belt and braces: make etags claim a buffer only when a tags table is
  ;;    actually loaded.  dumb-jump declines when it cannot find a project
  ;;    root, and without this the request would fall through to etags and
  ;;    resurrect the TAGS prompt.  Guarded so it stays correct if xref/etags
  ;;    load later.
  (defun my-etags-xref-backend-only-with-tags ()
    "Return the `etags' xref backend only when a tags table is loaded.
Stock `etags--xref-backend' claims every buffer, which makes xref prompt
\"Visit tags table\" even though this config never uses TAGS."
    (when (or tags-file-name tags-table-list)
      'etags))

  (defun my-xref-disable-unconditional-etags ()
    "Replace the always-on etags xref backend with a tags-file-aware one."
    (remove-hook 'xref-backend-functions #'etags--xref-backend)
    (remove-hook 'xref-backend-functions #'my-etags-xref-backend-only-with-tags)
    (add-hook 'xref-backend-functions #'my-etags-xref-backend-only-with-tags t))
  (with-eval-after-load 'xref (my-xref-disable-unconditional-etags))
  (with-eval-after-load 'etags (my-xref-disable-unconditional-etags))
  (my-xref-disable-unconditional-etags)

  ;; ------------------------------------------------------------------
  ;; Jira integration
  ;; ------------------------------------------------------------------
  ;; Client: jira.el -- a magit-like tabular dashboard for browsing the board.
  ;;
  ;; Credentials live in ~/.authinfo (plaintext).  Add a line like:
  ;;
  ;;   machine YOURCOMPANY.atlassian.net login you@corp.com password JIRA_API_TOKEN
  ;;
  ;; (use the *host only*, no https:// prefix, no port).  To encrypt later,
  ;; rename it to ~/.authinfo.gpg -- jira.el reads it via auth-source.

  ;; All Jira settings live in the Customize group `my-jira'.  Open the
  ;; setup screen with  SPC o j r  (or M-x my/jira-setup), edit values and
  ;; press "Apply and Save" (C-x C-s).  Saving re-applies the config to
  ;; jira.el immediately AND persists it across restarts (values are
  ;; written to the auto-generated `dotspacemacs/emacs-custom-settings'
  ;; block at the bottom of this file).  To add a new setting later, just
  ;; add one more defcustom to this group -- it appears in the same screen.
  (defgroup my-jira nil
    "My Jira integration settings (jira.el dashboard + helper commands)."
    :group 'applications
    :prefix "my-jira-")

  (defun my/jira--custom-set (sym val)
    "Set SYM to VAL, then re-apply the Jira configuration.
Used as the `:set' function of every `my-jira' option so that saving a
value in the setup screen (SPC o j r) takes effect immediately."
    (set-default sym val)
    ;; Invalidate caches that depend on these settings (if already defined).
    (when (boundp 'my/jira--sprint-names-cache)
      (setq my/jira--sprint-names-cache nil))
    (when (boundp 'my/jira--fix-version-names-cache)
      (setq my/jira--fix-version-names-cache nil))
    (when (fboundp 'my/jira-configure)
      (my/jira-configure)))

  (defcustom my-jira-url "https://nsw-education.atlassian.net"
    "Your Jira Cloud site, e.g. \"https://acme.atlassian.net\".
Used as `jira-base-url' and for auth-source `machine' matching."
    :type 'string
    :group 'my-jira
    :set #'my/jira--custom-set)

  (defcustom my-jira-email "jacob.cui1@det.nsw.edu.au"
    "Corp email / auth-source login used as `jira-username'."
    :type 'string
    :group 'my-jira
    :set #'my/jira--custom-set)

  (defcustom my-jira-issues-max-results 100
    "Max records requested per API call (Jira Cloud caps this at 100).
jira.el's default is 30; 100 means status sorting / filtering applies
across more than one page of results.  Also used for sprint-name fetches."
    :type 'integer
    :group 'my-jira
    :set #'my/jira--custom-set)

  (defcustom my-jira-issues-fetch-all-pages t
    "When non-nil, load EVERY matching issue into one dashboard screen.
Jira Cloud returns at most 100 issues per API request (a hard server
cap), so without this you see one page at a time and page with
`?' then `M-n' / `M-p'.  With it on, the my/jira-* display commands
walk every nextPageToken page and merge all issues into the table.
Note: pressing `g' (refresh) from inside the dashboard returns to the
paged view; re-run the my/jira-* command to load all pages again."
    :type 'boolean
    :group 'my-jira
    :set #'my/jira--custom-set)

  (defcustom my-jira-sprint-boards '("1726" "1736")
    "AIE board ids used to collect sprint names for completion."
    :type '(repeat string)
    :group 'my-jira
    :set #'my/jira--custom-set)

  (defcustom my-jira-fix-version-project "AIE"
    "Project key whose fix versions are offered for completion."
    :type 'string
    :group 'my-jira
    :set #'my/jira--custom-set)

  (defcustom my-jira-current-sprint nil
    "Sprint used as the default by `my/jira-sprint-issues' and
`my/jira-sprint-all-issues' when invoked with an empty name.
Edit it in the setup screen (SPC o j r)."
    :type '(choice (const :tag "None" nil) string)
    :group 'my-jira
    :set #'my/jira--custom-set)

  (defcustom my-jira-current-fix-version nil
    "Fix version used as the default by `my/jira-fix-version-issues' and
`my/jira-fix-version-all-issues' when invoked with an empty name.
Edit it in the setup screen (SPC o j r)."
    :type '(choice (const :tag "None" nil) string)
    :group 'my-jira
    :set #'my/jira--custom-set)

  (defun my/jira-host ()
    "Return the bare host of `my-jira-url' (for auth-source `machine' matching)."
    (url-host (url-generic-parse-url my-jira-url)))

  (defun my/jira-api-token ()
    "Look up the Jira API token from ~/.authinfo for `my-jira-url'.
Falls back to a host-only match if the login does not match."
    (let* ((host (my/jira-host))
           (found (or (car (auth-source-search :host host :user my-jira-email
                                               :require '(:secret) :max 1))
                      (car (auth-source-search :host host
                                               :require '(:secret) :max 1)))))
      (when found
        (let ((secret (plist-get found :secret)))
          (if (functionp secret) (funcall secret) secret)))))

  (defun my/jira-configure ()
    "Push the `my-jira' settings into jira.el.
Safe to call repeatedly; run it after reloads to refresh the token.
Saving any value in the setup screen (SPC o j r) also calls this."
    (interactive)
    (let ((token (or (my/jira-api-token) "")))
      ;; --- jira (dashboard / board view) ---
      (when (boundp 'jira-base-url)
        (setq jira-base-url my-jira-url
              jira-username my-jira-email
              jira-api-version 3
              ;; Jira Cloud API token, NOT a Personal Access Token.
              jira-token-is-personal-access-token nil
              jira-token token
              ;; Page size: `my-jira-issues-max-results' (default 100) so
              ;; status sorting / filtering applies across more than one
              ;; page of results.  jira.el's own default is 30.
              jira-issues-max-results my-jira-issues-max-results)))
    (when (called-interactively-p 'interactive)
      (message "Jira configured: %s (page size %d, token %s)"
               my-jira-url
               my-jira-issues-max-results
               (if (string-empty-p (or (my/jira-api-token) "")) "MISSING" "loaded"))))

  ;; Apply now (covers the case where a package is already loaded) AND after
  ;; each package loads lazily (covers autoload-on-first-use).
  (my/jira-configure)
  (with-eval-after-load 'jira (my/jira-configure))
  ;; 'SPC o j b' autoloads jira-issues.el directly (feature 'jira' is never
  ;; loaded), so also re-apply credentials when that file comes in.
  (with-eval-after-load 'jira-issues (my/jira-configure))

  ;; ---- evil integration for jira.el buffers ----
  ;; jira.el's detail/issues buffers define their own single-key bindings
  ;; (?, U, g, C, O, f, ...) on plain major-mode maps copied from
  ;; magit-section-mode-map.  With evil (vim) enabled, evil's NORMAL state
  ;; shadows them -- e.g. `?' becomes `evil-search-backward', so pressing ?
  ;; then U then e just builds a "?Ue" search string in the echo area.
  ;; Fix: put these buffers in evil EMACS state (same trick magit uses), so
  ;; the packages' own keys reach their keymaps directly.
  (with-eval-after-load 'evil
    (dolist (m '(jira-detail-mode jira-issues-mode))
      (when (fboundp 'evil-set-initial-state)
        (evil-set-initial-state m 'emacs))))
  ;; Some jira buffers are created/derived in a way that re-enters normal
  ;; state; force emacs state on entry as a belt-and-suspenders measure.
  (add-hook 'jira-detail-mode-hook
            (lambda () (when (fboundp 'evil-emacs-state) (evil-emacs-state))))
  (add-hook 'jira-issues-mode-hook
            (lambda () (when (fboundp 'evil-emacs-state) (evil-emacs-state))))
  ;; Open the board dashboard:  M-x jira-issues   (or SPC o j b)
  ;; Transient menu inside the dashboard:  ?
  ;;
  ;; NOTE: jira-issues (SPC o j b) loads its data asynchronously and renders on
  ;; the tablist revert hook.  If the table looks empty/stuck right after
  ;; opening, press `g' to refresh, or open the filter menu with `?'.  The
  ;; helpers below force a query so you never depend on transient defaults.

  (defun my/jira-my-issues ()
    "Open the jira.el dashboard and force-show issues assigned to me."
    (interactive)
    (my/jira-configure)
    (require 'jira)
    (my/jira--display-jql "assignee = currentUser() ORDER BY updated DESC"))


  (defun my/jira--normalize-sprint (sprint)
    "Strip whitespace and surrounding quotes from SPRINT."
    (setq sprint (string-trim sprint))
    (when (and (> (length sprint) 1)
               (or (and (eq (aref sprint 0) ?\")
                        (eq (aref sprint (1- (length sprint))) ?\"))
                   (and (eq (aref sprint 0) ?\')
                        (eq (aref sprint (1- (length sprint))) ?\'))))
      (setq sprint (substring sprint 1 -1)))
    sprint)

  (defun my/jira--fetch-json (url)
    "Synchronously GET URL with the configured Jira auth and return parsed JSON.
Signals an error on timeout (10s) so callers fall back to free-text input."
    (let ((url-request-method "GET")
          (url-request-extra-headers
           (list (cons "Authorization"
                       (jira-api--auth-header jira-username (or (my/jira-api-token) ""))))))
      (let ((buf (url-retrieve-synchronously url nil nil 10)))
        (unless buf (error "Timeout fetching %s" url))
        (with-current-buffer buf
          (goto-char (point-min))
          (search-forward "\n\n")
          (json-read)))))

  (defvar my/jira--sprint-names-cache nil
    "Cache: (timestamp . list-of-sprint-names) for `my/jira--sprint-names'.")

  (defun my/jira--sprint-names ()
    "Return the deduplicated sprint names for `my-jira-sprint-boards'.
Fetches all pages synchronously; cached for 10 minutes.  Returns nil on
any error (callers fall back to free-text input)."
    (let ((now (float-time)))
      (if (and my/jira--sprint-names-cache
               (< (- now (car my/jira--sprint-names-cache)) 600))
          (cdr my/jira--sprint-names-cache)
        (let ((names '()))
          (dolist (board my-jira-sprint-boards)
            (condition-case nil
                (let ((start 0) (done nil))
                  (while (not done)
                    (let* ((url (format
                                 "%s/rest/agile/1.0/board/%s/sprint?state=active,closed,future&maxResults=%d&startAt=%d"
                                 jira-base-url board my-jira-issues-max-results start))
                           (data (my/jira--fetch-json url))
                           ;; json-read may return the JSON array as a
                           ;; vector or a list depending on the caller.
                           (vs (let ((raw (cdr (assoc 'values data))))
                                 (if (vectorp raw) (append raw nil) raw))))
                      (dolist (s vs)
                        (push (cdr (assoc 'name s)) names))
                      (setq done (or (null vs) (eq (cdr (assoc 'isLast data)) t)))
                      (setq start (+ start (length vs))))))
              (error nil)))
          (let ((all (seq-uniq (reverse names))))
            (setq my/jira--sprint-names-cache (cons (float-time) all))
            all)))))

  (defun my/jira--read-sprint ()
    "Read a sprint name, falling back to `my-jira-current-sprint' when empty.
Completes against the real sprint names fetched from Jira when possible.
Just RET uses the current sprint; typing a name also updates
`my-jira-current-sprint'.  Signals a user-error when no sprint is set."
    (my/jira-configure)
    (require 'jira)
    (let* ((names (my/jira--sprint-names))
           ;; Always include the current value so RET on the default can
           ;; never be rejected by the strict matcher; if a strict match is
           ;; still rejected, fall back to free-text input (never abort).
           (coll (if my-jira-current-sprint
                     (seq-uniq (cons my-jira-current-sprint names))
                   names))
           (prompt (format "Jira sprint (default %s): "
                           (or my-jira-current-sprint "none")))
           (input (if coll
                      (condition-case err
                          (completing-read prompt coll nil t my-jira-current-sprint)
                        (error (read-string prompt nil nil my-jira-current-sprint)))
                    (read-string prompt nil nil my-jira-current-sprint)))
           (sprint (if (stringp input) (my/jira--normalize-sprint input) "")))
      (cond ((string-empty-p sprint)
             (if my-jira-current-sprint
                 my-jira-current-sprint
               (user-error "No sprint set -- set it in the setup screen (SPC o j r) first")))
            (t
             (setq my-jira-current-sprint sprint)
             sprint))))

  (defun my/jira-sprint-issues (sprint)
    "Show MY issues in SPRINT (e.g. \"AIE Sprint 74\") in the dashboard.
With an empty SPRINT (just RET), use the sprint set in the setup
screen (SPC o j r)."
    (interactive (list (my/jira--read-sprint)))
    (my/jira-configure)
    (require 'jira)
    (my/jira--display-jql
     (format "assignee = currentUser() AND sprint = \"%s\" ORDER BY updated DESC"
             sprint)))

  (defun my/jira-sprint-all-issues (sprint)
    "Show ALL issues in SPRINT (every assignee) in the dashboard.
With an empty SPRINT (just RET), use the sprint set in the setup
screen (SPC o j r)."
    (interactive (list (my/jira--read-sprint)))
    (my/jira-configure)
    (require 'jira)
    (my/jira--display-jql
     (format "sprint = \"%s\" ORDER BY updated DESC" sprint)))


  (defun my/jira--display-jql (jql)
    "Open the jira.el dashboard and display issues matching JQL.
Pins the query as the transient's `--jql=' argument BEFORE opening the
dashboard, so even the INITIAL refresh already uses OUR query (no flash
of the unfiltered default list), and later refreshes ('?' then 'g', 'l',
tablist-revert, pagination) keep it too.
When `my-jira-issues-fetch-all-pages' is non-nil, walks every
nextPageToken page and merges ALL matching issues into one screen."
    (require 'jira)
    (when (boundp 'transient-values)
      (setf (alist-get 'jira-issues-menu transient-values)
            (list (concat "--jql=" jql))))
    (jira-issues)
    (if my-jira-issues-fetch-all-pages
        (my/jira--fetch-all-when-idle jql 0)
      (my/jira--fetch-when-idle jql 0)))

  (defun my/jira--fetch-when-idle (jql attempt)
    "Apply JQL to the issues table once it is idle, retrying ATTEMPT times.
jira.el refuses new fetches while `jira-issues--loading-p' is non-nil, so
keep retrying until the initial load finishes (or give up after 10s)."
    (if (not (get-buffer "*Jira Issues*"))
        nil
      (if (not (and (boundp 'jira-issues--loading-p) jira-issues--loading-p))
          (with-current-buffer "*Jira Issues*"
            ;; Pin the query as the transient's `--jql=' argument too, so
            ;; that later refreshes ('?' then 'g', 'l', tablist-revert,
            ;; pagination) rebuild the SAME JQL instead of falling back to
            ;; the transient defaults (--myself) and dumping all issues.
            (when (boundp 'transient-values)
              (setf (alist-get 'jira-issues-menu transient-values)
                    (list (concat "--jql=" jql))))
            (setq-local jira-issues--current-jql jql)
            (when (fboundp 'jira-issues--fetch-and-display)
              (jira-issues--fetch-and-display nil))
            (message "Jira JQL: %s" jql))
        (if (< attempt 50)
            (run-with-timer 0.2 nil #'my/jira--fetch-when-idle jql (1+ attempt))
          (message "Jira: timed out waiting for the initial load")))))

  (defun my/jira--search-sync (params)
    "Synchronously call the Jira search endpoint with PARAMS (alist).
Returns the parsed response alist, or nil on failure.  Uses the same
endpoint jira.el auto-detected (search/jql, falling back to search)."
    (let ((endpoint (or jira-search-endpoint "search/jql")))
      (condition-case err
          (let* ((response (jira-api-call "GET" endpoint :params params :sync t))
                 (status (request-response-status-code response)))
            (cond ((and response (= status 200))
                   (request-response-data response))
                  ;; Old Jira servers lack search/jql: retry once on /search.
                  ((and response (= status 404) (equal endpoint "search/jql"))
                   (let ((resp (jira-api-call "GET" "search" :params params :sync t)))
                     (when (and resp (= (request-response-status-code resp) 200))
                       (request-response-data resp))))
                  (t nil)))
        (error (message "Jira search sync failed: %S" err) nil))))

  (defun my/jira--fetch-all-issues (jql)
    "Fetch ALL issues matching JQL by walking every nextPageToken page.
Returns a vector of issue alists (merged across pages), or nil on error.
Jira Cloud caps each request at 100 results regardless of
`jira-issues-max-results', so this loops until no token remains."
    (let* ((parent (lambda (fd) (jira-table-field-parent jira-issues-fields fd)))
           (fields (append (mapcar parent jira-issues-table-fields)
                           jira-issues-required-fields))
           (fields-str (mapconcat (lambda (x) (format "%s" x))
                                  (cl-remove nil fields) ","))
           (all (vector))
           (token nil)
           (done nil))
      (while (not done)
        (let* ((params `(("jql" . ,jql)
                         ("maxResults" . ,jira-issues-max-results)
                         ("fields" . ,fields-str)))
               (params (if token (append params `(("nextPageToken" . ,token))) params))
               (data (my/jira--search-sync params)))
          (if (null data)
              (setq done t)   ;; stop on error, keep what we have
            (let* ((issues (or (cdr (assoc 'issues data)) (vector)))
                   (next (cdr (assoc 'nextPageToken data))))
              (setq all (vconcat all issues))
              (setq token next)
              (setq done (null next))))))
      (when (> (length all) 0) all)))

  (defun my/jira--fetch-all-when-idle (jql attempt)
    "Once the dashboard is idle, load EVERY page of JQL into the table.
Retries ATTEMPT times while `jira-issues--loading-p' is non-nil (same
strategy as `my/jira--fetch-when-idle').  Renders the merged result
directly via `tabulated-list-entries' so all issues appear at once."
    (if (not (get-buffer "*Jira Issues*"))
        nil
      (if (not (and (boundp 'jira-issues--loading-p) jira-issues--loading-p))
          (with-current-buffer "*Jira Issues*"
            ;; Keep the JQL pinned for later refreshes, as the paged path does.
            (when (boundp 'transient-values)
              (setf (alist-get 'jira-issues-menu transient-values)
                    (list (concat "--jql=" jql))))
            (setq-local jira-issues--current-jql jql)
            (let ((issues (my/jira--fetch-all-issues jql)))
              (if (null issues)
                  (message "Jira: could not load all pages for %s" jql)
                (setq jira-issues--raw-issues issues)
                (setq jira-issues--pagination-current nil
                      jira-issues--pagination-next nil
                      jira-issues--pagination-previous nil)
                (setq tabulated-list-entries
                      (mapcar #'jira-issues--data-format-issue issues))
                (setq jira-issues-key-summary-map
                      (jira-issues-store-issues-info issues))
                (tabulated-list-print t)
                (message "Jira JQL (%d issues, all pages): %s"
                         (length issues) jql))))
        (if (< attempt 50)
            (run-with-timer 0.2 nil #'my/jira--fetch-all-when-idle jql (1+ attempt))
          (message "Jira: timed out waiting for the initial load")))))

  ;; --- fix version commands (mirror the sprint commands) ---
  (defvar my/jira--fix-version-names-cache nil
    "Cache: (timestamp . list-of-version-names) for `my/jira--fix-version-names'.")

  (defun my/jira--fix-version-names ()
    "Return the fix version names for `my-jira-fix-version-project', cached 10 min.
Returns nil on error (callers fall back to free-text input)."
    (let ((now (float-time)))
      (if (and my/jira--fix-version-names-cache
               (< (- now (car my/jira--fix-version-names-cache)) 600))
          (cdr my/jira--fix-version-names-cache)
        (let ((names '()))
          (condition-case nil
              (let* ((data (my/jira--fetch-json
                            (format "%s/rest/api/3/project/%s/versions"
                                    jira-base-url my-jira-fix-version-project)))
                     ;; /versions returns a JSON array -> may be a vector.
                     (vs (if (vectorp data) (append data nil) data)))
                (dolist (v vs)
                  (push (cdr (assoc 'name v)) names)))
            (error nil))
          (let ((all (seq-uniq (reverse names))))
            (setq my/jira--fix-version-names-cache (cons (float-time) all))
            all)))))

  (defun my/jira--read-fix-version ()
    "Read a fix version, falling back to `my-jira-current-fix-version' when empty.
Completes against the real version names when possible; just RET uses the
current fix version.  Signals a user-error when none is set."
    (my/jira-configure)
    (require 'jira)
    (let* ((names (my/jira--fix-version-names))
           (coll (if my-jira-current-fix-version
                     (seq-uniq (cons my-jira-current-fix-version names))
                   names))
           (prompt (format "Jira fix version (default %s): "
                           (or my-jira-current-fix-version "none")))
           (input (if coll
                      (condition-case err
                          (completing-read prompt coll nil t my-jira-current-fix-version)
                        (error (read-string prompt nil nil my-jira-current-fix-version)))
                    (read-string prompt nil nil my-jira-current-fix-version)))
           (version (if (stringp input) (my/jira--normalize-sprint input) "")))
      (cond ((string-empty-p version)
             (if my-jira-current-fix-version
                 my-jira-current-fix-version
               (user-error "No fix version set -- set it in the setup screen (SPC o j r) first")))
            (t
             (setq my-jira-current-fix-version version)
             version))))

  (defun my/jira-fix-version-issues (version)
    "Show MY issues in fix version VERSION (e.g. \"eduChat 9\").
With an empty VERSION (just RET), use the fix version set in the
setup screen (SPC o j r)."
    (interactive (list (my/jira--read-fix-version)))
    (my/jira-configure)
    (require 'jira)
    (my/jira--display-jql
     (format "assignee = currentUser() AND fixVersion = \"%s\" ORDER BY updated DESC"
             version)))

  (defun my/jira-fix-version-all-issues (version)
    "Show ALL issues in fix version VERSION (every assignee).
With an empty VERSION (just RET), use the fix version set in the
setup screen (SPC o j r)."
    (interactive (list (my/jira--read-fix-version)))
    (my/jira-configure)
    (require 'jira)
    (my/jira--display-jql
     (format "fixVersion = \"%s\" ORDER BY updated DESC" version)))


  (defun my/jira-board-my-issues (board-id)
    "Show MY cases on a Jira BOARD-ID in the jira.el dashboard.
Prompts for the board id (e.g. 1739).  Looks up the board's backing
filter via jira.el's own API layer (reliable auth + JSON parsing),
then queries `filter = N AND assignee = currentUser()'."
    (interactive "sJira board id (e.g. 1739): ")
    (my/jira-configure)
    (require 'jira)
    (message "Looking up filter for board %s..." board-id)
    (let ((url (format "%s/rest/agile/1.0/board/%s/configuration"
                       my-jira-url board-id)))
      (jira-api-call
       "GET" url
       :callback
       (lambda (data _response)
         (let ((filter-id (alist-get 'id (alist-get 'filter data))))
           (if (not filter-id)
               (message "Board %s returned no backing filter (response: %S)"
                        board-id data)
             (my/jira--display-jql
              (format "filter = %s AND assignee = currentUser() ORDER BY updated DESC"
                      filter-id)))))
       :error
       (lambda (&rest args)
         (message "Board %s lookup failed: %S" board-id args)))))

  (defun my/jira-board-all-issues (board-id)
    "Show ALL issues on Jira BOARD-ID (not just mine) in the dashboard."
    (interactive "sJira board id (e.g. 1739): ")
    (my/jira-configure)
    (require 'jira)
    (let ((url (format "%s/rest/agile/1.0/board/%s/configuration"
                       my-jira-url board-id)))
      (jira-api-call
       "GET" url
       :callback
       (lambda (data _response)
         (let ((filter-id (alist-get 'id (alist-get 'filter data))))
           (if (not filter-id)
               (message "Board %s returned no backing filter" board-id)
             (my/jira--display-jql
              (format "filter = %s ORDER BY updated DESC" filter-id)))))
       :error
       (lambda (&rest args)
         (message "Board %s lookup failed: %S" board-id args)))))

  (defun my/jira-show-issue (key)
    "Show a single Jira issue KEY (e.g. AIE-4233) in jira.el's detail view."
    (interactive "sJira issue key: ")
    (my/jira-configure)
    (require 'jira)
    ;; The detail view formats using cached fields/statuses; make sure the
    ;; basic-data cache is warm, then show the issue.
    (when (fboundp 'jira-api-get-basic-data)
      (unless (and (boundp 'jira-fields) jira-fields)
        (jira-api-get-basic-data)))
    (if (fboundp 'jira-detail-show-issue)
        (jira-detail-show-issue key)
      (message "jira-detail-show-issue not available in this jira.el version")))

  (defun my/jira-setup ()
    "Open the Jira setup screen: the Customize buffer for group `my-jira'.
Edit any value and press \"Apply and Save\" (C-x C-s); saving persists the
value and re-applies it to jira.el immediately.  Add future settings by
adding more defcustoms to the `my-jira' group."
    (interactive)
    (customize-group 'my-jira))

  (defun my/jira-test-connection ()
    "Verify the configured Jira URL and credentials by fetching my profile.
Prints the account name/email on success, or an error message."
    (interactive)
    (my/jira-configure)
    (require 'jira)
    (condition-case err
        (let* ((url (format "%s/rest/api/3/myself" my-jira-url))
               (data (my/jira--fetch-json url)))
          (message "Jira OK: %s <%s>"
                   (cdr (assoc 'displayName data))
                   (cdr (assoc 'emailAddress data))))
      (error (message "Jira connection failed: %S" err))))

  ;; Spacemacs leader shortcuts under  SPC o j  (user "o" prefix).
  (spacemacs/declare-prefix "oj" "jira")
  (spacemacs/set-leader-keys
    "ojb" 'jira-issues                 ;; board dashboard (jira.el)
    "ojm" 'my/jira-my-issues           ;; dashboard forced to MY issues
    "ojp" 'my/jira-sprint-issues       ;; MY issues in a sprint (prompts for name)
    "oja" 'my/jira-sprint-all-issues   ;; ALL issues in a sprint (prompts for name)
    "ojv" 'my/jira-fix-version-issues    ;; MY issues in a fix version (prompts)
    "ojV" 'my/jira-fix-version-all-issues ;; ALL issues in a fix version (prompts)
    "ojd" 'my/jira-board-my-issues     ;; MY issues on a given board id (e.g. 1739)
    "ojD" 'my/jira-board-all-issues    ;; ALL issues on a given board id
    "ojs" 'my/jira-show-issue          ;; show one issue by key (detail view)
    "ojr" 'my/jira-setup               ;; open the Jira setup screen (Customize)
    "ojR" 'my/jira-configure)          ;; re-apply settings to jira.el (after manual edits)

  ;; Minesweeper: start zoomed in and render the board with square cells
  ;; ------------------------------------------------------------------
  ;; 1. The minesweeper buffer opens at the default font size, which is
  ;;    tiny.  We zoom the buffer with `text-scale-increase' (the same
  ;;    mechanism as SPC z x +) every time the game starts.
  ;; 2. Each cell is one character, and characters are much taller than
  ;;    wide (JetBrains Mono: line 1.32em vs. char 0.6em), so a 10x10
  ;;    board renders as a tall rectangle.  We fix this by displaying
  ;;    each cell as "digit + one space" using a *display* text property.
  ;;    That is purely visual: the buffer still holds one character per
  ;;    cell, so all of the package's position arithmetic keeps working
  ;;    after two small advices that undo the doubled display column.
  ;; 3. Question marks (?), like Windows Minesweeper: `m' or right-click
  ;;    cycles a hidden cell through flag -> ? -> unmarked; `.' toggles the
  ;;    question mark directly.  A ? cell is not protected, so choosing it
  ;;    still reveals it (use . when you're unsure about a cell).  Unlike
  ;;    Windows, ? marks count toward the "N of M marked" footer total.
  (defvar my-minesweeper-zoom-steps 4
    "Text-scale steps (1.2x each) to zoom the minesweeper buffer at start.
Fine-tune at any time with `SPC z x' (+/-), or edit this number.")
  (defvar my-minesweeper-cell-pad 1
    "Extra display spaces appended after each minesweeper cell character.
1 makes each cell two characters wide, which makes a 10x10 board ~square
with JetBrains Mono.  Increase it for wider cells.")
  (defvar my-minesweeper-square-font nil
    "Optional font family for the minesweeper buffer, e.g. \"Menlo\" or
\"SF Mono\" (their lower line-height/char-width ratio lands the cells
even closer to square).  nil = use your default font.")
  (defvar my-minesweeper-font-remap nil
    "Internal: face-remap cookie for `my-minesweeper-square-font'.")
  (defvar my-minesweeper-questions (make-hash-table :test 'equal)
    "Internal: holds 't at (row, col) for cells marked with a question mark (?).

Like Windows Minesweeper's \"?\", a question-marked cell is not protected
-- choosing it reveals it.  Unlike Windows, a ? cell DOES count toward the
\"N of M marked\" footer total, just like a flag.")
  (defface my-minesweeper-question-face
    '((t (:foreground "#CC6600")))
    "Face for question-marked cells in minesweeper." :group 'minesweeper-faces)

  (defun my/minesweeper-pad-cell (val)
    "After `minesweeper-insert-value' inserts a cell character, render it
as the character followed by `my-minesweeper-cell-pad' spaces.

The digit carries a `cursor' property so the point cursor is drawn on
the cell character itself, not on the trailing padding space."
    (put-text-property (1- (point)) (point) 'display
                       (concat (propertize (char-to-string val) 'cursor t)
                               (make-string my-minesweeper-cell-pad ?\s))))

  (defun my/minesweeper-position (orig &rest args)
    "Around-advice for `minesweeper-position': divide the column by the
number of display columns each cell occupies (doubled by the padding),
and recompute `in-bounds' with the corrected column."
    (let ((pos (apply orig args)))
      (setcar (cdr pos) (/ (cadr pos) (1+ my-minesweeper-cell-pad)))
      (setcar (cddr pos) (minesweeper-in-bounds (car pos) (cadr pos)))
      pos))

  (defun my/minesweeper-next-line ()
    "Like `minesweeper-next-line', but stay in the same cell column."
    (interactive)
    (when (< (line-number-at-pos) *minesweeper-board-height*)
      (let ((column (/ (current-column) (1+ my-minesweeper-cell-pad))))
        (forward-line)
        (forward-char column))))

  (defun my/minesweeper-previous-line ()
    "Like `previous-line', but stay in the same cell column."
    (interactive)
    (when (> (line-number-at-pos) 1)
      (let ((column (/ (current-column) (1+ my-minesweeper-cell-pad))))
        (forward-line -1)
        (forward-char column))))

  (defun my/minesweeper-questioned (row col)
    "Return 't iff (ROW, COL) is marked with a question mark."
    (gethash (list row col) my-minesweeper-questions))

  (defun my/minesweeper-question (row col)
    "Mark (ROW, COL) with a question mark.

Counts toward the \"N of M marked\" footer total, so the marked number
goes up by one, like a flag."
    (unless (my/minesweeper-questioned row col)
      (puthash (list row col) 't my-minesweeper-questions)
      (setq *minesweeper-mark-count* (1+ *minesweeper-mark-count*))))

  (defun my/minesweeper-unquestion (row col)
    "Remove the question mark from (ROW, COL).

Also removes it from the marked total."
    (when (my/minesweeper-questioned row col)
      (remhash (list row col) my-minesweeper-questions)
      (setq *minesweeper-mark-count* (1- *minesweeper-mark-count*))))

  (defun my/minesweeper-view-mine (orig row col &optional reveal)
    "Around-advice for `minesweeper-view-mine': show ? for questioned cells."
    (let ((val (funcall orig row col reveal)))
      (if (and (eq val ?-) (my/minesweeper-questioned row col))
          ??
        val)))

  (defun my/minesweeper-invert-mark (row col)
    "Override `minesweeper-invert-mark': cycle flag -> ? -> unmarked."
    (when (and (minesweeper-in-bounds row col)
               (not (minesweeper-is-revealed row col)))
      (cond ((minesweeper-marked row col)
             (minesweeper-unmark row col)
             (my/minesweeper-question row col))
            ((my/minesweeper-questioned row col)
             (my/minesweeper-unquestion row col))
            (t
             (minesweeper-mark row col)))))

  (defun my/minesweeper-toggle-question ()
    "Toggle the question mark on the cell at point.

If the cell is flagged, the flag is converted into a question mark.
Question-marked cells are not protected: choosing them reveals them."
    (interactive)
    (unless *minesweeper-game-over*
      (cl-multiple-value-bind (row col in-bounds) (minesweeper-position)
        (when in-bounds
          (if (my/minesweeper-questioned row col)
              (my/minesweeper-unquestion row col)
            (when (minesweeper-marked row col)
              (minesweeper-unmark row col))
            (my/minesweeper-question row col))
          (minesweeper-print-field)))))

  (defun my/minesweeper-reveal (orig row col)
    "Around-advice for `minesweeper-reveal': drop the ? once revealed."
    (let ((result (funcall orig row col)))
      (my/minesweeper-unquestion row col)
      result))

  (defun my/minesweeper-init (&rest _)
    "After-advice for `minesweeper-init': reset all question marks."
    (setq my-minesweeper-questions (make-hash-table :test 'equal)))

  (defun my/minesweeper-setup ()
    "Buffer-local display setup run whenever the minesweeper buffer is entered:
zoom, optional square font, and line spacing.  Key bindings are applied by
the `with-eval-after-load' block below so they survive config reloads."
    (when (display-graphic-p)
      (let ((current (or (bound-and-true-p text-scale-mode-amount) 0)))
        (when (< current my-minesweeper-zoom-steps)
          (text-scale-increase (- my-minesweeper-zoom-steps current)))))
    (when (bound-and-true-p my-minesweeper-font-remap)
      (face-remap-remove-relative my-minesweeper-font-remap)
      (setq my-minesweeper-font-remap nil))
    (when my-minesweeper-square-font
      (setq my-minesweeper-font-remap
            (face-remap-add-relative 'default :family my-minesweeper-square-font)))
    (setq-local line-spacing nil)
    ;; Never wrap board rows: a 30-wide board is 60 display columns once each
    ;; cell is padded, and with wrapping the grid collapses into one long line.
    (setq-local truncate-lines t))

  (defun my/minesweeper-fit-pad (&optional _reveal)
    "Fit the board to its window so rows never wrap.

Uses the desired cell padding (global `my-minesweeper-cell-pad', default 1 =
square-ish cells with JetBrains Mono) and only reduces it when the window is
too narrow to fit the full board at that padding.  Cells never grow beyond the
desired value, so a wide window keeps square cells.  All measurements are in
pixels at the buffer's current (zoomed) font, so the fit is exact no matter
how the window is split or zoomed.  Runs before every `minesweeper-print-field'
and on window resize."
    (when (and (boundp '*minesweeper-board-width*)
               *minesweeper-board-width*)
      (let* ((win (get-buffer-window (current-buffer) t))
             (want (if (boundp 'my-minesweeper-cell-pad)
                       (or (default-value 'my-minesweeper-cell-pad) 1)
                     1))
             (pad want))
        (when win
          (let* ((base-char (max 1 (/ (float (window-pixel-width win))
                                      (max 1 (window-width win)))))
                 (zoom (expt 1.2 (or (bound-and-true-p text-scale-mode-amount) 0)))
                 (char-px (* base-char zoom))
                 (row-px (* *minesweeper-board-width* (1+ pad) char-px)))
            (while (and (> pad 0)
                        (> row-px (- (window-pixel-width win) 4)))
              (setq pad (1- pad)
                    row-px (* *minesweeper-board-width* (1+ pad) char-px)))
            (setq-local my-minesweeper-cell-pad pad))))))

  (defun my/minesweeper-on-window-resize (&rest _)
    "Re-fit padding and reprint the board when its window changes size."
    (when (and (get-buffer "minesweeper")
               (get-buffer-window (get-buffer "minesweeper") t))
      (with-current-buffer "minesweeper"
        (when (and (derived-mode-p 'minesweeper-mode)
                   (boundp '*minesweeper-board-width*)
                   *minesweeper-board-width*)
          (let ((old my-minesweeper-cell-pad))
            (my/minesweeper-fit-pad)
            (when (/= old my-minesweeper-cell-pad)
              (minesweeper-print-field)))))))

  (with-eval-after-load 'minesweeper
    ;; This block is re-evaluated on every config reload (SPC f e R), so it
    ;; must be idempotent: advice-remove is a no-op when an advice is not
    ;; installed, and define-key / add-hook / puthash replace rather than
    ;; duplicate.  That way the advices and key bindings below are re-applied
    ;; cleanly on every load, not just the first one.
    (advice-remove 'minesweeper-insert-value #'my/minesweeper-pad-cell)
    (advice-add 'minesweeper-insert-value :after #'my/minesweeper-pad-cell)
    (advice-remove 'minesweeper-position #'my/minesweeper-position)
    (advice-add 'minesweeper-position :around #'my/minesweeper-position)
    (advice-remove 'minesweeper-next-line #'my/minesweeper-next-line)
    (advice-add 'minesweeper-next-line :override #'my/minesweeper-next-line)
    (advice-remove 'minesweeper-view-mine #'my/minesweeper-view-mine)
    (advice-add 'minesweeper-view-mine :around #'my/minesweeper-view-mine)
    (advice-remove 'minesweeper-invert-mark #'my/minesweeper-invert-mark)
    (advice-add 'minesweeper-invert-mark :override #'my/minesweeper-invert-mark)
    (advice-remove 'minesweeper-reveal #'my/minesweeper-reveal)
    (advice-add 'minesweeper-reveal :around #'my/minesweeper-reveal)
    (advice-remove 'minesweeper-init #'my/minesweeper-init)
    (advice-add 'minesweeper-init :after #'my/minesweeper-init)
    (advice-remove 'minesweeper-print-field #'my/minesweeper-fit-pad)
    (advice-add 'minesweeper-print-field :before #'my/minesweeper-fit-pad)
    (add-hook 'window-size-change-functions #'my/minesweeper-on-window-resize)
    (puthash ?? 'my-minesweeper-question-face *minesweeper-faces*)
    (add-hook 'minesweeper-mode-hook #'my/minesweeper-setup)
    ;; Key bindings live here -- not in the mode hook -- so they exist as
    ;; soon as the package loads and are refreshed by SPC f e R even if the
    ;; game buffer is never re-entered (e.g. starting a new game from the
    ;; end-of-game prompt).
    (define-key minesweeper-mode-map (kbd "p") 'my/minesweeper-previous-line)
    (define-key minesweeper-mode-map (kbd "C-p") 'my/minesweeper-previous-line)
    (define-key minesweeper-mode-map (kbd ".") 'my/minesweeper-toggle-question)
    (when (fboundp 'evil-define-key)
      (evil-define-key 'normal minesweeper-mode-map "k" 'my/minesweeper-previous-line)
      (evil-define-key 'normal minesweeper-mode-map "." 'my/minesweeper-toggle-question)))

  ;; ---- Clickable Jira issue keys in org buffers (e.g. AIE-2513) ----
  ;; Plain text like "AIE-2513" anywhere in an org file becomes a real link
  ;; you can hover and click -- no need to type [[...]].  This uses Emacs's
  ;; built-in bug-reference-mode (progmodes/bug-reference.el), which turns
  ;; regexp matches into overlay "buttons": it shows the 'link' face, a
  ;; highlight on hover, and a "mouse-1, C-c RET: visit this bug" tooltip.
  ;;
  ;; Add more project keys here (and save the setup screen SPC o j r) to make
  ;; them clickable too, e.g. '("AIE" "ABC" "OPS").
  (defcustom my-jira-link-project-keys '("AIE")
    "Jira project keys whose KEY-123 references become clickable in org.
The key is matched literally; the digits after the dash are appended to
my-jira-url/browse/.  Edit via the setup screen (SPC o j r)."
    :type '(repeat string)
    :group 'my-jira
    :set #'my/jira--custom-set)

  (defun my/jira--bug-reference-regexp ()
    "Return a bug-reference-bug-regexp for my-jira-link-project-keys.
Subexpression 1 is the whole KEY-123 text (the clickable region, and what
bug-reference-url-format receives); subexpression 2 is the number."
    (concat "\\b\\("
            (regexp-opt my-jira-link-project-keys)
            "-\\([0-9]+\\)\\)\\b"))

  (defun my/jira-bug-reference-url ()
    "Return the Jira browse URL for the issue reference at point.
Called by bug-reference-mode with match data set.  Uses the full match,
e.g. the text AIE-2513, and reads my-jira-url live so it tracks changes
made in the setup screen (SPC o j r)."
    (concat (replace-regexp-in-string "/+\\'" "" my-jira-url)
            "/browse/"
            (match-string-no-properties 0)))

  (defun my/jira-enable-link-mode ()
    "Make Jira KEY-123 references hoverable/clickable in the current buffer.
Intended for org-mode-hook.  Sets the bug-reference variables
buffer-locally and enables bug-reference-mode; because both variables are
set first, bug-reference's own VC/Gnus auto-setup is skipped."
    (setq-local bug-reference-bug-regexp (my/jira--bug-reference-regexp))
    ;; A function (rather than a "%s" string) so my-jira-url is re-read on
    ;; every click, including after it is changed in the setup screen.
    (setq-local bug-reference-url-format #'my/jira-bug-reference-url)
    (require 'bug-reference)
    ;; Show the hand pointer on hover (bug-reference only sets 'mouse-face).
    (put 'bug-reference 'pointer 'hand)
    (bug-reference-mode 1)
    ;; Existing buffers are already fontified, and jit-lock only calls
    ;; bug-reference-fontify for unfontified text -- so without this, turning
    ;; the mode on in an already-open buffer shows nothing until you edit or
    ;; scroll.  Flush so overlays are created on the next redisplay.
    (font-lock-flush))

  ;; Enable in every org buffer.  To also get links in source-code comments,
  ;; add (add-hook 'prog-mode-hook #'my/jira-enable-link-mode) there.
  (add-hook 'org-mode-hook #'my/jira-enable-link-mode)

  ;; SPC f e R reloads this file but does not re-run org-mode-hook for buffers
  ;; that are already open, so linkify those too on every reload.
  (dolist (buf (buffer-list))
    (with-current-buffer buf
      (when (derived-mode-p 'org-mode)
        (my/jira-enable-link-mode))))

  ;; ===== Mail: Gnus over IMAP, configured from ~/.env =================
  ;; The account lives in ~/.env (MAIL_* variables) on each machine, so no
  ;; secret is committed here.  Gnus + nnimap + smtpmail ship with Emacs:
  ;; unlike the mu4e/notmuch layers this needs no `mu', `mbsync' or
  ;; `notmuch' binary, and no root to install one.
  ;;
  ;;   SPC o e e   Gnus group buffer        SPC o e i   INBOX
  ;;   SPC o e c   compose a message        SPC o e s   search all mail
  ;;   SPC o e a   Archive                  SPC o e t   Trash
  ;;   SPC o e d   Drafts                   SPC o e m   move article
  ;;
  ;; In a summary buffer: RET read, r reply, R reply-all, f forward,
  ;; B m move to a mailbox, B DEL delete (nnimap expunges when you leave
  ;; the group), C-c C-a attach a file.  Search uses IMAP search syntax,
  ;; e.g. from:jacob subject:invoice since:2026-11-01; M-x
  ;; gnus-group-read-ephemeral-search-group searches any selection of
  ;; groups instead (e.g. after marking them).
  ;;
  ;; After editing ~/.env run M-x my/mail-setup (or SPC f e R) to re-read
  ;; it; the password is copied to ~/.emacs.d/.cache/mail-authinfo (0600)
  ;; so ~/.env stays the single source of truth.  Keep ~/.env at mode 600.
  (defgroup my-mail nil
    "Email account read from ~/.env (MAIL_* variables)."
    :group 'mail)

  (defcustom my/mail-env-file (expand-file-name "~/.env")
    "File holding the MAIL_* account settings, one KEY=VALUE per line.
It may use `export', quotes and `#' comments like a shell dotfile.
Read at startup and by `my/mail-setup'; never written by Emacs."
    :type 'file
    :group 'my-mail)

  (defcustom my/mail-authinfo-file
    (expand-file-name "~/.emacs.d/.cache/mail-authinfo")
    "auth-source file generated from `my/mail-env-file' (mode 0600).
Kept out of this repo and out of ~/.authinfo so the generated mail
credentials cannot leak into git or clash with the Jira entry."
    :type 'file
    :group 'my-mail)

  (defcustom my/mail-server-name "cloudrevel"
    "Gnus server name for the IMAP account.
It is the `NAME' in `nnimap+NAME:INBOX'; changing it later renames all
local group references, so set it once."
    :type 'string
    :group 'my-mail)

  (defcustom my/mail-search-mailboxes
    '("INBOX" "INBOX.Archive" "INBOX.Sent" "INBOX.Drafts")
    "Mailboxes searched by `my/mail-search', using server mailbox names.
Trash and Junk are excluded on purpose; search any other selection of
groups with `gnus-group-read-ephemeral-search-group'."
    :type '(repeat string)
    :group 'my-mail)

  (defcustom my/mail-move-targets
    '("INBOX" "INBOX.Archive" "INBOX.Sent" "INBOX.Drafts"
      "INBOX.Trash" "INBOX.Junk")
    "Mailboxes offered by `my/mail-move-to', using server mailbox names."
    :type '(repeat string)
    :group 'my-mail)

  (defun my/mail--unquote (value)
    "Strip matching quotes or a trailing comment from VALUE."
    (cond
     ((string-prefix-p "\"" value)
      (or (and (string-match "\\`\"\\(.*?\\)\"" value)
               (match-string 1 value))
          value))
     ((string-prefix-p "'" value)
      (or (and (string-match "\\`'\\(.*?\\)'" value)
               (match-string 1 value))
          value))
     (t (string-trim (replace-regexp-in-string "[ \t]+#.*\\'" "" value)))))

  (defun my/mail--read-env (file)
    "Parse FILE and return its MAIL_* settings as an alist.
Handles `export KEY=VALUE', single/double quotes and `#' comments."
    (let (settings)
      (when (file-readable-p file)
        (with-temp-buffer
          (insert-file-contents file)
          (goto-char (point-min))
          (while (re-search-forward
                  (concat "^[ \t]*\\(?:export[ \t]+\\)?"
                          "\\(MAIL_[A-Za-z0-9_]+\\)[ \t]*=[ \t]*\\(.*\\)$")
                  nil t)
            (let ((key (match-string 1))
                  (value (my/mail--unquote (string-trim (match-string 2)))))
              (unless (string-empty-p value)
                (push (cons key value) settings))))))
      (nreverse settings)))

  (defun my/mail-setting (env &rest keys)
    "Return the first non-empty value for KEYS in ENV, an alist."
    (seq-some (lambda (key)
                (let ((value (cdr (assoc key env))))
                  (and value (not (string-empty-p value)) value)))
              keys))

  (defvar my/mail-settings nil
    "Alist describing the active mail account, or nil when ~/.env has none.")

  (defun my/mail--netrc-quote (string)
    "Quote STRING for a netrc password field."
    (concat "\"" (replace-regexp-in-string "[\\\\\"]" "\\\\\\&" string) "\""))

  (defun my/mail--write-authinfo (settings)
    "Write SETTINGS to `my/mail-authinfo-file' when its content changed.
The file gets mode 0600; it is only written when needed, so a reload
does not rewrite it on every startup."
    (let* ((user (alist-get 'user settings))
           (password (my/mail--netrc-quote (alist-get 'password settings)))
           (content
            (concat
             "# Generated by my/mail-setup from "
             (abbreviate-file-name my/mail-env-file)
             " -- do not edit; run M-x my/mail-setup instead.\n"
             (format "machine %s login %s password %s port %d\n"
                     (alist-get 'host settings) user password
                     (alist-get 'imap-port settings))
             (format "machine %s login %s password %s port %d\n"
                     (alist-get 'smtp-host settings) user password
                     (alist-get 'smtp-port settings)))))
      (unless (and (file-exists-p my/mail-authinfo-file)
                   (string= content
                            (with-temp-buffer
                              (insert-file-contents my/mail-authinfo-file)
                              (buffer-string))))
        (make-directory (file-name-directory my/mail-authinfo-file) t)
        (let ((coding-system-for-write 'utf-8-unix))
          (write-region content nil my/mail-authinfo-file nil 'silent))
        (set-file-modes my/mail-authinfo-file #o600))))

  (defun my/mail--stream-type (port)
    "Return the connection type for a mail PORT."
    (cond ((= port 465) 'ssl)
          ((= port 993) 'ssl)
          ((= port 143) 'starttls)
          ((= port 587) 'starttls)
          (t 'plain)))

  (defun my/mail--apply ()
    "Apply `my/mail-settings' to Gnus, message, smtpmail and auth-source."
    (require 'auth-source)
    (let* ((settings my/mail-settings)
           (host (alist-get 'host settings))
           (user (alist-get 'user settings))
           (imap-port (alist-get 'imap-port settings))
           (smtp-host (alist-get 'smtp-host settings))
           (smtp-port (alist-get 'smtp-port settings))
           (method (list 'nnimap my/mail-server-name
                         (list 'nnimap-address host)
                         (list 'nnimap-server-port imap-port)
                         (list 'nnimap-stream (my/mail--stream-type imap-port))
                         (list 'nnimap-user user)
                         (list 'nnimap-list-patterns '("INBOX" "INBOX.*"))
                         (list 'nnimap-expunge 'on-exit))))
      (setq gnus-secondary-select-methods (list method)
            gnus-select-method '(nnnil "")
            gnus-message-archive-method method
            gnus-message-archive-group "INBOX.Sent"
            gnus-posting-styles
            `((".*" (name ,(alist-get 'full-name settings))
                    (address ,(alist-get 'address settings))))
            gnus-always-read-dribble-file t
            ;; Subscribe mailboxes found on the server automatically (the
            ;; account has no news spool); 1000 avoids the "how many
            ;; articles" prompt on big mailboxes / first sync.
            gnus-check-new-newsgroups t
            gnus-subscribe-newsgroup-method 'gnus-subscribe-alphabetically
            gnus-large-newsgroup 1000
            mm-text-html-renderer 'shr
            message-send-mail-function 'smtpmail-send-it
            send-mail-function 'smtpmail-send-it
            smtpmail-smtp-server smtp-host
            smtpmail-smtp-service smtp-port
            smtpmail-smtp-user user
            smtpmail-stream-type (my/mail--stream-type smtp-port)
            smtpmail-debug-info nil
            user-mail-address (alist-get 'address settings)
            user-full-name (alist-get 'full-name settings)
            auth-sources (cons my/mail-authinfo-file
                               (delete my/mail-authinfo-file auth-sources))
            auth-source-save-behavior nil)))

  (defun my/mail-setup ()
    "Read ~/.env and (re)configure Gnus, smtpmail and auth-source.
Runs at startup and is safe to call again after editing ~/.env."
    (interactive)
    (let* ((env (my/mail--read-env my/mail-env-file))
           (address (my/mail-setting env "MAIL_ADDRESS" "MAIL_USERNAME"
                                     "MAIL_USERNAE"))
           (user (my/mail-setting env "MAIL_USERNAME" "MAIL_USERNAE"
                                  "MAIL_ADDRESS"))
           (password (my/mail-setting env "MAIL_PASSWORD"))
           (host (my/mail-setting env "MAIL_INCOMING_SERVER"
                                  "MAIL_OUTGOING_SERVER"))
           (smtp-host (my/mail-setting env "MAIL_OUTGOING_SERVER"
                                       "MAIL_INCOMING_SERVER"))
           (imap-port (string-to-number
                       (or (my/mail-setting env "MAIL_IMAP_PORT") "993")))
           (smtp-port (string-to-number
                       (or (my/mail-setting env "MAIL_SMTP_PORT") "465")))
           (full-name (my/mail-setting env "MAIL_FULL_NAME")))
      (cond
       ((not (and address user password host smtp-host))
        (setq my/mail-settings nil)
        (when (file-exists-p my/mail-env-file)
          (message "Mail: %s lacks MAIL_ADDRESS/MAIL_USERNAME/MAIL_PASSWORD/MAIL_INCOMING_SERVER; mail disabled."
                   (abbreviate-file-name my/mail-env-file))))
       (t
        (setq my/mail-settings
              (list (cons 'address address)
                    (cons 'user user)
                    (cons 'password password)
                    (cons 'host host)
                    (cons 'smtp-host smtp-host)
                    (cons 'imap-port imap-port)
                    (cons 'smtp-port smtp-port)
                    (cons 'full-name
                          (or full-name
                              (and (string-match "\\`\\([^@]+\\)@" address)
                                   (capitalize (match-string 1 address)))
                              (capitalize user-login-name)))))
        (my/mail--write-authinfo my/mail-settings)
        (my/mail--apply)
        (let ((modes (ignore-errors (file-modes my/mail-env-file))))
          (when (and modes (not (zerop (logand modes #o077))))
            (message "Mail: warning: %s is readable by other users; run `chmod 600 %s'."
                     (abbreviate-file-name my/mail-env-file)
                     (abbreviate-file-name my/mail-env-file))))
        (message "Mail: %s via %s (IMAP %d, SMTP %d)"
                 address host imap-port smtp-port)))))

  (defun my/mail--group (mailbox)
    "Return the Gnus group name for MAILBOX on `my/mail-server-name'."
    (format "nnimap+%s:%s" my/mail-server-name mailbox))

  (defun my/mail-open (mailbox)
    "Open MAILBOX (an IMAP mailbox name such as \"INBOX\") in Gnus."
    (interactive "sMailbox (INBOX, INBOX.Sent, ...): ")
    (require 'gnus)
    (unless (gnus-alive-p) (gnus))
    (with-current-buffer gnus-group-buffer
      (gnus-group-read-group t t (my/mail--group mailbox))))

  (defun my/mail-open-inbox ()
    "Open the INBOX in Gnus."
    (interactive)
    (my/mail-open "INBOX"))

  (defun my/mail-open-archive ()
    "Open the Archive mailbox in Gnus."
    (interactive)
    (my/mail-open "INBOX.Archive"))

  (defun my/mail-open-trash ()
    "Open the Trash mailbox in Gnus."
    (interactive)
    (my/mail-open "INBOX.Trash"))

  (defun my/mail-open-drafts ()
    "Open the Drafts mailbox in Gnus."
    (interactive)
    (my/mail-open "INBOX.Drafts"))

  (defun my/mail-compose ()
    "Compose a new message from the configured account.
Starts Gnus first when needed, so the sent copy is archived in Sent."
    (interactive)
    (require 'gnus-msg)
    (unless (gnus-alive-p) (gnus))
    (gnus-msg-mail))

  (defun my/mail-search (query)
    "Search the account server-side with QUERY and show the matches.
QUERY uses IMAP search syntax, e.g.
  from:jacob subject:invoice since:2026-11-01"
    (interactive (list (read-string "Search mail (e.g. from:jacob subject:invoice): ")))
    (when (string-empty-p query)
      (user-error "Empty search"))
    (require 'gnus)
    (unless (gnus-alive-p) (gnus))
    (with-current-buffer gnus-group-buffer
      (gnus-group-read-ephemeral-search-group
       nil
       `((search-query-spec . ((query . ,query)))
         (search-group-spec
          ;; Gnus server names use a colon (`nnimap:NAME'); only the
          ;; group prefix uses a plus (`nnimap+NAME:INBOX').
          . (,(cons (format "nnimap:%s" my/mail-server-name)
                    (mapcar #'my/mail--group my/mail-search-mailboxes))))))))

  (defun my/mail-move-to (mailbox)
    "Move the article(s) at point to MAILBOX.
Only useful from a Gnus summary buffer."
    (interactive
     (list (completing-read "Move to mailbox: " my/mail-move-targets)))
    (gnus-summary-move-article 1 (my/mail--group mailbox)))

  ;; `o' is this config's user prefix (SPC o c claude-code, SPC o j jira,
  ;; SPC o m magit sections); mail takes SPC o e.
  (spacemacs/declare-prefix "oe" "email")
  (spacemacs/set-leader-keys
    "oee" #'gnus
    "oei" #'my/mail-open-inbox
    "oec" #'my/mail-compose
    "oes" #'my/mail-search
    "oem" #'my/mail-move-to
    "oea" #'my/mail-open-archive
    "oet" #'my/mail-open-trash
    "oed" #'my/mail-open-drafts)

  (my/mail-setup)

  ;; ===== Machine-local overrides =====================================
  ;; Laptop-specific settings (absolute paths, fonts, per-host tweaks,
  ;; opened-files helpers, ...) must NOT be committed to this repo.  Put
  ;; them in ~/.spacemacs.local instead: it is loaded here, at the very
  ;; end of user-config, and deploy-spacemacs.sh never touches it, so it
  ;; survives every deploy.  Keep the code below identical on all
  ;; machines; per-machine differences belong in ~/.spacemacs.local.
  ;; NOTE: this runs late, so it can only override settings that are read
  ;; after startup (hooks, keymaps, user-land vars).  dotspacemacs-*
  ;; startup knobs are consumed before this point and must stay in the
  ;; shared file (edit it in the repo and re-deploy).
  (let ((spacemacs-local-file (expand-file-name "~/.spacemacs.local")))
    (when (file-exists-p spacemacs-local-file)
      (load spacemacs-local-file nil :nomessage)))
  )

;; Do not write anything past this comment. This is where Emacs will
;; auto-generate custom variable definitions.
(defun dotspacemacs/emacs-custom-settings ()
  "Emacs custom settings.
This is an auto-generated function, do not modify its content directly, use
Emacs customize menu instead.
This function is called at the very end of Spacemacs initialization."
  (custom-set-variables
   ;; custom-set-variables was added by Custom.
   ;; If you edit it by hand, you could mess it up, so be careful.
   ;; Your init file should contain only one such instance.
   ;; If there is more than one, they won't work right.
   '(ai-code-cli "codex")
   '(ns-alternate-modifier 'super)
   '(ns-command-modifier 'meta)
   '(ns-control-modifier 'control)
   '(org-support-shift-select 'always)
   '(package-selected-packages
     '(ace-link add-node-modules-path aggressive-indent aider all-the-icons
                anaconda-mode auto-compile auto-highlight-symbol auto-yasnippet
                avy-jump-helm-line blamer breadcrumb bui centered-cursor-mode
                clean-aindent-mode closql code-cells column-enforce-mode company
                company-anaconda company-web concurrent consult consult-lsp ctable
                cython-mode dap-mode deferred define-word devdocs diff-hl diminish
                dired-quick-sort disable-mouse dotenv-mode drag-stuff dumb-jump
                elisp-def elisp-demos elisp-slime-nav emacsql emr epc eval-sexp-fu
                evil-anzu evil-args evil-cleverparens evil-collection
                evil-easymotion evil-escape evil-evilified-state evil-exchange
                evil-goggles evil-iedit-state evil-indent-plus evil-lion
                evil-lisp-state evil-matchit evil-mc evil-nerd-commenter
                evil-numbers evil-surround evil-textobj-line evil-tutor
                evil-unimpaired evil-visual-mark-mode evil-visualstar
                expand-region eyebrowse fancy-battery flycheck flycheck-elsa
                flycheck-package flycheck-pos-tip forge ggtags ghub git-link
                git-messenger git-modes git-timemachine gitignore-templates
                golden-ratio google-translate gptel grizzl helm-ag
                helm-c-yasnippet helm-comint helm-company helm-cscope
                helm-descbinds helm-ls-git helm-lsp helm-make helm-mode-manager
                helm-org helm-projectile helm-purpose helm-pydoc helm-swoop
                helm-xref hide-comnt highlight-indentation highlight-numbers
                highlight-parentheses hl-todo holy-mode htmlize hungry-delete
                hybrid-mode impatient-mode import-js importmagic indent-guide
                info+ inspector js-doc js2-mode js2-refactor json-reformat
                link-hint lisp-chat live-py-mode livid-mode llama load-env-vars
                lorem-ipsum lsp-docker lsp-mode lsp-origami lsp-pyright
                lsp-treemacs lsp-ui macrostep magit magit-section markdown-mode
                mermaid-mode minesweeper multi-line multiple-cursors nameless
                nodejs-repl nose npm-mode open-junk-file org org-superstar origami
                overseer package-lint page-break-lines paradox password-generator
                pcre2el pet pip-requirements pipenv pippel poetry popwin pos-tip
                prettier-js py-isort py-yapf pydoc pyenv-mode pylookup
                python-pytest pythonic pyvenv quickrun rainbow-delimiters
                reformatter restart-emacs ruff-format simple-httpd skewer-mode
                smeargle space-doc spaceline spacemacs-purpose-popwin
                spacemacs-whitespace-cleanup sphinx-doc string-edit-at-point
                string-inflection symbol-overlay symon term-cursor tern tetris-60
                toc-org transient transient-dwim treemacs-evil
                treemacs-icons-dired treemacs-magit treemacs-persp
                treemacs-projectile treepy typescript-mode undo-fu-session uuidgen
                uv vi-tilde-fringe volatile-highlights vundo web-beautify
                web-completion-data wgrep winum with-editor writeroom-mode
                ws-butler xcscope yaml yaml-mode yapfify yasnippet
                yasnippet-snippets)))
  (custom-set-faces
   ;; custom-set-faces was added by Custom.
   ;; If you edit it by hand, you could mess it up, so be careful.
   ;; Your init file should contain only one such instance.
   ;; If there is more than one, they won't work right.
   )
  )
