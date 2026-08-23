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
