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
   '(sql
     (python :variables
             python-backend 'lsp
             python-formatter 'ruff)
     typescript
     javascript
     vue
     yaml
     emacs-lisp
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
  ;; Suppress cl/lib deprecation warnings from older packages
  (setq byte-compile-warnings '(not cl-functions))

  ;; Ensure file extensions map to correct major modes (must run before layers!)
  (add-to-list 'auto-mode-alist '("\\.py\\'" . python-mode))
  (add-to-list 'auto-mode-alist '("\\.vue\\'" . vue-mode))
  (add-to-list 'auto-mode-alist '("\\.tsx?\\'" . typescript-mode))
  (add-to-list 'auto-mode-alist '("\\.jsx?\\'" . js-mode))
  (add-to-list 'auto-mode-alist '("\\.ya?ml\\'" . yaml-mode))
  (add-to-list 'auto-mode-alist '("\\.json\\'" . json-mode))
  )

(defun dotspacemacs/user-config ()
  "Configuration for user code:
This function is called at the very end of Spacemacs startup, after layer
configuration.
Put your configuration code here, except for variables that should be set
before packages are loaded."
  (setq mac-command-modifier 'control)

  ;; Fix Magit version conflict with transient (built-in package)
  (setq package-install-upgrade-built-in t)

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
  ;; RET on a file/hunk now opens it beside Magit instead of replacing it.
  ;; (Magit has no `magit-display-file-buffer-function' variable, which is why
  ;; the previous setq had no effect; remapping the visit keys is the supported
  ;; way to do this.)
  (with-eval-after-load 'magit-diff
    ;; RET / C-o visit in the other window (reuses a window already showing the
    ;; file when possible, otherwise splits).
    (define-key magit-diff-mode-map (kbd "RET")
      'magit-diff-visit-file-other-window)
    (define-key magit-diff-mode-map (kbd "C-o")
      'magit-diff-visit-file-other-window)
    ;; Same for diff sections shown inside the status buffer.
    (define-key magit-status-mode-map (kbd "RET")
      'magit-diff-visit-file-other-window)
    (define-key magit-status-mode-map (kbd "C-o")
      'magit-diff-visit-file-other-window))

  ;; Spacemacs/evil rebind RET in Magit via evil-collection, so also override it
  ;; there once that keymap is loaded (otherwise evil's normal-state RET wins).
  (with-eval-after-load 'evil-collection-magit
    (evil-collection-define-key 'normal 'magit-status-mode-map
      (kbd "RET") 'magit-diff-visit-file-other-window)
    (evil-collection-define-key 'normal 'magit-diff-mode-map
      (kbd "RET") 'magit-diff-visit-file-other-window))

  ;; LSP configuration
  (setq lsp-enable-hover t
        lsp-enable-snippet-completion t
        lsp-log-io nil  ;; Disable verbose logging
        lsp-print-performance nil
        lsp-lens-enable nil)  ;; Disable code lens for better performance

  ;; Python: use only pyright, aggressively block other servers
  (with-eval-after-load 'lsp-mode
    (setq lsp-warn-no-matched-clients nil
          lsp-disabled-clients '(semgrep-ls ruff-lsp ruff ty-ls pyls pylsp mspyls)
          lsp-log-max nil)  ;; Disable logging to reduce spam

    ;; NOTE: The old `lsp--warn-no-such-client' advice was removed: that
    ;; function does not exist in current lsp-mode, so the advice was dead
    ;; code. The "servers support current file..." warning is already
    ;; silenced by `lsp-warn-no-matched-clients' set to nil above.

    ;; NOTE: Do NOT advise `lsp--filter-clients'. In lsp-mode it is a plain
    ;; helper `(lsp--filter-clients PRED)' that returns clients matching a
    ;; predicate -- NOT an advisable "return the client list" hook. Advising
    ;; it :around (and, in the original code, naming the advice the same as the
    ;; function) clobbered the real definition and caused infinite recursion
    ;; ("Lisp nesting exceeds max-lisp-eval-depth" on buffer revert).
    ;; Disabling unwanted servers is already handled correctly above by
    ;; `lsp-disabled-clients', which is the officially supported mechanism.

    ;; Also prevent LSP from checking if these executables exist
    (defun my-lsp-resolve-final-command (orig-fun command &rest args)
      "Skip executable check for unwanted servers."
      (if (member (car command) '("semgrep" "ruff" "ty" "pyls" "pylsp"))
          nil  ;; Return nil to skip this server
        (apply orig-fun command args)))
    (advice-add 'lsp-resolve-final-command :around #'my-lsp-resolve-final-command))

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

  ;; Add delay before LSP requests for Vue files
  (with-eval-after-load 'lsp-mode
    (setq lsp-idle-delay 0.5)  ;; Wait 500ms before sending requests
    (add-to-list 'lsp-enabled-clients 'volar))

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

  ;; Markdown configuration - use pandoc for better code block rendering
  (with-eval-after-load 'markdown-mode
    (setq markdown-command "pandoc --standalone --from=markdown --to=html --highlight-style=pygments"))

  ;; Mermaid diagram rendering. Uses the `mmdc' CLI (mermaid-cli) installed via
  ;; `npm install -g @mermaid-js/mermaid-cli'. exec-path-from-shell (above) puts
  ;; the nvm bin dir on PATH so Emacs can find mmdc.
  (with-eval-after-load 'mermaid-mode
    ;; Absolute path avoids depending on PATH resolution inside Emacs.
    (setq mermaid-mmdc-location "/Users/Jacob.Cui1/.nvm/versions/node/v24.13.1/bin/mmdc")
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
    (setq sql-send-terminator t))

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

  ;; Also bind in evil normal/visual/motion so nothing shadows them there.
  (with-eval-after-load 'evil
    (dolist (map (list evil-normal-state-map
                       evil-visual-state-map
                       evil-motion-state-map))
      (define-key map (kbd "M-<up>")   #'my-scroll-fast-down)
      (define-key map (kbd "M-<down>") #'my-scroll-fast-up)))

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
  (with-eval-after-load 'diff-hl
    (setq diff-hl-draw-borders nil))
  (global-diff-hl-mode)
  (diff-hl-flydiff-mode)                ;; update markers live (no save needed)
  (with-eval-after-load 'diff-hl
    (with-eval-after-load 'magit
      (add-hook 'magit-pre-refresh-hook  #'diff-hl-magit-pre-refresh)
      (add-hook 'magit-post-refresh-hook #'diff-hl-magit-post-refresh)))
  ;; Also show diff-hl markers in dired/treemacs-style buffers.
  (add-hook 'dired-mode-hook #'diff-hl-dired-mode)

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

  ;; --- breadcrumb.el: buffer-wide project/path breadcrumb ---
  ;; Complements lsp-headerline breadcrumb; works even in non-LSP buffers.
  (with-eval-after-load 'breadcrumb
    (setq breadcrumb-project-max-length 0.5
          breadcrumb-imenu-max-length 0.5))
  ;; Toggle project+imenu breadcrumb header with SPC t B.
  (when (fboundp 'breadcrumb-mode)
    (spacemacs/set-leader-keys "t B" 'breadcrumb-mode))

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

  ;; --- dumb-jump: go-to-definition fallback (no LSP required) ---
  (with-eval-after-load 'dumb-jump
    (setq dumb-jump-selector 'completing-read
          dumb-jump-force-searcher 'rg))
  (add-hook 'xref-backend-functions #'dumb-jump-xref-activate)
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
                avy-jump-helm-line bui centered-cursor-mode clean-aindent-mode
                closql code-cells column-enforce-mode company company-anaconda
                company-web concurrent ctable cython-mode dap-mode deferred
                define-word devdocs diminish dired-quick-sort disable-mouse
                dotenv-mode drag-stuff dumb-jump elisp-def elisp-demos
                elisp-slime-nav emacsql emr epc eval-sexp-fu evil-anzu evil-args
                evil-cleverparens evil-collection evil-easymotion evil-escape
                evil-evilified-state evil-exchange evil-goggles evil-iedit-state
                evil-indent-plus evil-lion evil-lisp-state evil-matchit evil-mc
                evil-nerd-commenter evil-numbers evil-surround evil-textobj-line
                evil-tutor evil-unimpaired evil-visual-mark-mode evil-visualstar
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
    (setq-local line-spacing nil))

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

  ;; Set this to your real Jira Cloud site, e.g. "https://acme.atlassian.net"
  ;; NOTE: use `setq' (not `defvar') so editing these values and reloading
  ;; with SPC f e R actually re-applies them.  `defvar' only assigns when the
  ;; symbol is unbound, so a stale value would survive a reload.
  (setq my-jira-url "https://nsw-education.atlassian.net")   ;; your Jira Cloud site
  (setq my-jira-email "jacob.cui1@det.nsw.edu.au")           ;; corp email / auth-source login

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
    "Push URL/credentials into jira.el.
Safe to call repeatedly; run it after reloads to refresh the token."
    (interactive)
    (let ((token (or (my/jira-api-token) "")))
      ;; --- jira (dashboard / board view) ---
      (when (boundp 'jira-base-url)
        (setq jira-base-url my-jira-url
              jira-username my-jira-email
              jira-api-version 3
              ;; Jira Cloud API token, NOT a Personal Access Token.
              jira-token-is-personal-access-token nil
              jira-token token)))
    (when (called-interactively-p 'interactive)
      (message "Jira configured: %s (token %s)"
               my-jira-url
               (if (string-empty-p (or (my/jira-api-token) "")) "MISSING" "loaded"))))

  ;; Apply now (covers the case where a package is already loaded) AND after
  ;; each package loads lazily (covers autoload-on-first-use).
  (my/jira-configure)
  (with-eval-after-load 'jira (my/jira-configure))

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
    (jira-issues)
    ;; Ensure basic data + a concrete query, then refresh the table.
    (run-with-timer
     0.3 nil
     (lambda ()
       (when (get-buffer "*Jira Issues*")
         (with-current-buffer "*Jira Issues*"
           (setq-local jira-issues--current-jql
                       "assignee = currentUser() ORDER BY updated DESC")
           (when (fboundp 'jira-issues--fetch-and-display)
             (jira-issues--fetch-and-display nil)))))))

  (defun my/jira--display-jql (jql)
    "Open the jira.el dashboard and display issues matching JQL."
    (require 'jira)
    (jira-issues)
    (run-with-timer
     0.3 nil
     (lambda ()
       (when (get-buffer "*Jira Issues*")
         (with-current-buffer "*Jira Issues*"
           (setq-local jira-issues--current-jql jql)
           (when (fboundp 'jira-issues--fetch-and-display)
             (jira-issues--fetch-and-display nil))
           (message "Jira JQL: %s" jql))))))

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

  ;; Spacemacs leader shortcuts under  SPC o j  (user "o" prefix).
  (spacemacs/declare-prefix "oj" "jira")
  (spacemacs/set-leader-keys
    "ojb" 'jira-issues                 ;; board dashboard (jira.el)
    "ojm" 'my/jira-my-issues           ;; dashboard forced to MY issues
    "ojd" 'my/jira-board-my-issues     ;; MY issues on a given board id (e.g. 1739)
    "ojD" 'my/jira-board-all-issues    ;; ALL issues on a given board id
    "ojs" 'my/jira-show-issue          ;; show one issue by key (detail view)
    "ojr" 'my/jira-configure)          ;; re-apply URL/token after edits
  )
