# Spacemacs Search Tools Installation Guide

This guide provides detailed instructions for installing all recommended search tools for Spacemacs on Ubuntu/Debian systems. These tools significantly improve search performance and functionality in Spacemacs.

## Overview

Spacemacs supports multiple search tools in order of preference:
1. **ag** (The Silver Searcher) - Fastest and most feature-rich
2. **rg** (ripgrep) - Very fast with excellent Unicode support
3. **pt** (The Platinum Searcher) - Go-based alternative
4. **ack** - Traditional Perl-based tool
5. **grep** - System fallback

## Prerequisites

- Ubuntu 24.04 LTS (or compatible Debian-based system)
- sudo privileges
- Internet connection

## Installation Instructions

### 1. Update System Packages

```bash
sudo apt update
sudo apt upgrade -y
```

### 2. Install ag (The Silver Searcher)

The Silver Searcher is the fastest and most recommended search tool.

```bash
sudo apt install -y silversearcher-ag
```

**Verify installation:**
```bash
ag --version
# Expected output: ag version 2.2.0
```

### 3. Install rg (ripgrep)

ripgrep is an extremely fast line-oriented search tool.

```bash
# Install via snap (recommended for latest version)
sudo snap install ripgrep --classic

# Alternative: Install via apt (may be older version)
# sudo apt install -y ripgrep
```

**Verify installation:**
```bash
rg --version
# Expected output: ripgrep 12.1.0
```

### 4. Install ack

ack is a traditional Perl-based search tool.

```bash
sudo apt install -y ack
```

**Verify installation:**
```bash
ack --version
# Expected output: ack v3.7.0
```

### 5. Install pt (The Platinum Searcher)

The Platinum Searcher is a Go-based search tool. Since it's not available in standard repositories, we'll install it from a pre-built binary.

```bash
# Download the latest release
wget -O /tmp/pt.tar.gz https://github.com/monochromegane/the_platinum_searcher/releases/download/v2.2.0/pt_linux_amd64.tar.gz

# Extract and install
cd /tmp
tar -xzf pt.tar.gz
sudo mv pt_linux_amd64/pt /usr/local/bin/
sudo chmod +x /usr/local/bin/pt

# Clean up
rm -rf /tmp/pt.tar.gz /tmp/pt_linux_amd64
```

**Verify installation:**
```bash
pt --version
# Expected output: pt version 2.2.0
```

### 6. Verify All Tools

Run this command to verify all search tools are installed and accessible:

```bash
echo "=== Search Tools Verification ==="
echo "ag: $(which ag) - $(ag --version | head -1)"
echo "rg: $(which rg) - $(rg --version | head -1)"
echo "pt: $(which pt) - $(pt --version | head -1)"
echo "ack: $(which ack) - $(ack --version | head -1)"
echo "grep: $(which grep) - $(grep --version | head -1)"
```

Expected output:
```
=== Search Tools Verification ===
ag: /usr/bin/ag - ag version 2.2.0
rg: /snap/bin/rg - ripgrep 12.1.0
pt: /usr/local/bin/pt - pt version 2.2.0
ack: /usr/bin/ack - ack v3.7.0
grep: /bin/grep - grep (GNU grep) 3.11
```

## Spacemacs Configuration

### Update .spacemacs Configuration

Add or modify the following line in your `~/.spacemacs` file:

```lisp
;; List of search tool executable names. Spacemacs uses the first installed
;; tool of the list. Supported tools are `rg', `ag', `pt', `ack' and `grep'.
;; (default '("rg" "ag" "pt" "ack" "grep"))
dotspacemacs-search-tools '("ag" "rg" "pt" "ack" "grep")
```

### Reload Spacemacs Configuration

After updating your configuration:

1. **Option 1**: Restart Emacs completely
2. **Option 2**: Reload configuration in Spacemacs:
   - Press `SPC f e R` (Spacemacs style)
   - Or press `M-m f e R` (Emacs style)

## Testing the Installation

### Test Search Commands in Spacemacs

1. **Test ag search:**
   - Press `SPC s a g` (help-ag)
   - This should open the ag search interface

2. **Test general search:**
   - Press `SPC s s` for general search
   - Spacemacs should automatically use the fastest available tool (ag)

3. **Test project search:**
   - Press `SPC s p` for project search
   - Should use ag for fast project-wide searching

## Troubleshooting

### Common Issues

#### 1. "ag is not installed" Error

**Problem**: Spacemacs still reports ag is not installed after installation.

**Solutions**:
- Restart Emacs completely
- Check if ag is in PATH: `which ag`
- Verify Spacemacs configuration is correct
- Try reloading configuration: `SPC f e R`

#### 2. Permission Denied for pt

**Problem**: Permission denied when running pt.

**Solution**:
```bash
sudo chmod +x /usr/local/bin/pt
```

#### 3. pt Not Found

**Problem**: pt command not found after installation.

**Solutions**:
- Check if /usr/local/bin is in PATH: `echo $PATH`
- Add to PATH if needed: `export PATH="/usr/local/bin:$PATH"`
- Add to ~/.bashrc for persistence:
  ```bash
  echo 'export PATH="/usr/local/bin:$PATH"' >> ~/.bashrc
  source ~/.bashrc
  ```

#### 4. Snap rg Not Working

**Problem**: rg installed via snap not working properly.

**Solutions**:
- Try installing via apt instead: `sudo apt install -y ripgrep`
- Check snap installation: `snap list | grep ripgrep`
- Reinstall snap version: `sudo snap remove ripgrep && sudo snap install ripgrep --classic`

### Verification Commands

```bash
# Check all tools are in PATH
which ag rg pt ack grep

# Test each tool works
ag --version
rg --version
pt --version
ack --version
grep --version

# Test search functionality
echo "test content" > /tmp/test.txt
ag "test" /tmp/test.txt
rg "test" /tmp/test.txt
pt "test" /tmp/test.txt
ack "test" /tmp/test.txt
rm /tmp/test.txt
```

## Performance Comparison

| Tool | Speed | Features | Memory Usage | Best For |
|------|-------|----------|--------------|----------|
| **ag** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | Low | General use, large codebases |
| **rg** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | Low | Unicode, complex patterns |
| **pt** | ⭐⭐⭐⭐ | ⭐⭐⭐ | Low | Go projects, simple searches |
| **ack** | ⭐⭐⭐ | ⭐⭐⭐ | Medium | Perl projects, compatibility |
| **grep** | ⭐⭐ | ⭐⭐ | Low | System fallback, simple text |

## Installing libvterm for Emacs vterm

libvterm is a library for terminal emulation that enables the `vterm` package in Emacs, providing a fully-fledged terminal emulator inside Emacs.

### Prerequisites

- Ubuntu 24.04 LTS (or compatible Debian-based system)
- sudo privileges
- Emacs with module support

### Installation Steps

#### 1. Install libvterm Library

```bash
# Install the core libvterm library and development files
sudo apt install -y libvterm0 libvterm-dev libvterm-bin
```

#### 2. Install Emacs vterm Packages

```bash
# Install the Emacs vterm module and elisp package
sudo apt install -y emacs-libvterm elpa-vterm
```

#### 3. Verify Installation

```bash
# Check libvterm version
pkg-config --modversion vterm

# Verify library files are installed
ls -la /usr/lib/x86_64-linux-gnu/libvterm*

# Check header files
ls -la /usr/include/vterm*

# Verify Emacs packages
dpkg -l | grep vterm
```

Expected output:
```
libvterm version: 0.3.3
```

### Spacemacs Configuration for vterm

#### Option 1: Add vterm to Configuration Layers

Add `vterm` to your `dotspacemacs-configuration-layers` in `~/.spacemacs`:

```lisp
dotspacemacs-configuration-layers
'(;; ... other layers ...
  vterm
  ;; ... other layers ...
  )
```

#### Option 2: Manual Configuration

Add to your `dotspacemacs/user-config` section:

```lisp
(defun dotspacemacs/user-config ()
  "Configuration for user code"
  
  ;; Load vterm
  (require 'vterm)
  
  ;; Optional: Set vterm shell
  (setq vterm-shell "/bin/bash")
  
  ;; Optional: Set vterm buffer name
  (setq vterm-buffer-name "vterm")
  
  ;; Optional: Enable vterm in project root
  (setq vterm-kill-buffer-on-exit t)
)
```

### Using vterm in Spacemacs

#### Key Bindings

| Key Binding | Action |
|-------------|--------|
| `SPC o t` | Open vterm in current window |
| `SPC o T` | Open vterm in new window |
| `SPC o t t` | Toggle vterm |
| `C-c C-c` | Send interrupt signal |
| `C-c C-z` | Send suspend signal |
| `C-c C-d` | Send EOF |
| `C-c C-l` | Clear buffer |

#### Commands

- `M-x vterm` - Open vterm buffer
- `M-x vterm-other-window` - Open vterm in other window
- `M-x vterm-copy-mode` - Enter copy mode
- `M-x vterm-send-next-key` - Send next key to terminal

### vterm Features

- **Full terminal emulation**: Supports all terminal features
- **Shell integration**: Works with bash, zsh, fish, etc.
- **Copy/paste**: Full clipboard integration
- **Scrollback**: Terminal history buffer
- **Colors**: Full color support
- **Unicode**: Complete Unicode support
- **Performance**: Fast and efficient

### Troubleshooting vterm

#### Common Issues

**1. "vterm module not found" Error**

```bash
# Check if emacs-libvterm is installed
dpkg -l | grep emacs-libvterm

# Reinstall if needed
sudo apt reinstall emacs-libvterm
```

**2. "libvterm not found" Error**

```bash
# Check if libvterm is installed
pkg-config --modversion vterm

# Install if missing
sudo apt install -y libvterm0 libvterm-dev
```

**3. vterm Not Loading in Spacemacs**

- Restart Emacs completely
- Check if vterm layer is enabled
- Try manual loading: `M-x vterm`

**4. Performance Issues**

```lisp
;; Add to dotspacemacs/user-config
(setq vterm-max-scrollback 10000)
(setq vterm-kill-buffer-on-exit t)
```

### Verification Commands

```bash
# Complete verification script
echo "=== libvterm Installation Verification ==="
echo "libvterm version: $(pkg-config --modversion vterm)"
echo "Library files:"
ls -la /usr/lib/x86_64-linux-gnu/libvterm*
echo "Header files:"
ls -la /usr/include/vterm*
echo "Emacs packages:"
dpkg -l | grep vterm
echo "pkg-config flags:"
pkg-config --cflags --libs vterm
```

### Alternative Installation Methods

#### From Source (if needed)

```bash
# Install build dependencies
sudo apt install -y build-essential cmake pkg-config

# Clone and build libvterm
git clone https://github.com/neovim/libvterm.git
cd libvterm
make
sudo make install
sudo ldconfig
```

#### Using Spacemacs Package Manager

```lisp
;; Add to dotspacemacs-additional-packages
dotspacemacs-additional-packages '(vterm)
```

## Configuring Emacs Server

Emacs server allows you to run Emacs in the background and connect to it from multiple clients, providing faster startup times and shared state.

### Enable Emacs Server in Spacemacs

The following configuration has been added to your `~/.spacemacs`:

```lisp
;; Enable Emacs server
dotspacemacs-enable-server t

;; Use default server socket directory
dotspacemacs-server-socket-dir nil

;; Keep server running when quitting Emacs
dotspacemacs-persistent-server t
```

### Additional Server Configuration

Server startup code in `dotspacemacs/user-config`:

```lisp
;; Emacs server configuration
(when (and (fboundp 'server-running-p)
           (not (server-running-p)))
  (server-start))
```

### Using the Emacs Server

#### Starting the Server

```bash
# Start Emacs in daemon mode (uses default server name)
emacs --daemon

# Or start with custom server name
emacs --daemon --server-name="my-server"
```

#### Connecting to the Server

```bash
# Open a new frame
emacsclient -c

# Open a file
emacsclient -c file.txt

# Open multiple files
emacsclient -c file1.txt file2.txt

# Open in terminal (no GUI)
emacsclient -t file.txt

# Connect to specific server
emacsclient -c --server-name="my-server"
```

### Server Key Bindings in Spacemacs

| Key Binding | Action |
|-------------|--------|
| `SPC q s` | Save buffers and kill server |
| `SPC q S` | Kill server without saving |
| `M-x server-start` | Start server manually |
| `M-x server-stop` | Stop server manually |
| `M-x server-running-p` | Check if server is running |

### Server Benefits

- **Faster startup**: Connect to existing Emacs instance
- **Shared state**: All clients share the same buffers and state
- **Resource efficiency**: Single Emacs process for multiple clients
- **Persistent sessions**: Keep Emacs running between terminal sessions

### Troubleshooting Server Issues

#### Server Not Starting

```bash
# Check if server is running
emacsclient --eval "(server-running-p)"

# Check for existing server processes
ps aux | grep emacs

# Check server socket (default location)
ls -la /tmp/emacs*
```

#### Connection Refused

```bash
# Check server status
emacsclient --eval "(server-running-p)"

# Start server manually
emacs --daemon

# Check server socket
ls -la /tmp/emacs*
```

#### Multiple Server Instances

```bash
# Kill all Emacs processes
pkill -f emacs

# Start fresh server
emacs --daemon
```

### Default Server Configuration

The server uses Emacs defaults:
- **Socket location**: `/tmp/emacs[UID]/server` (or `~/.emacs.d/server` if available)
- **Server name**: Default (no custom name)
- **Protocol**: Unix domain socket (faster than TCP)
- **Authentication**: File-based (automatic)

## Additional Resources

- [The Silver Searcher (ag) Documentation](https://github.com/ggreer/the_silver_searcher)
- [ripgrep (rg) Documentation](https://github.com/BurntSushi/ripgrep)
- [The Platinum Searcher (pt) Documentation](https://github.com/monochromegane/the_platinum_searcher)
- [ack Documentation](https://beyondgrep.com/)
- [vterm Documentation](https://github.com/akermu/emacs-libvterm)
- [libvterm Documentation](https://github.com/neovim/libvterm)
- [Spacemacs Documentation](https://develop.spacemacs.org/)

## Maintenance

### Updating Tools

```bash
# Update ag
sudo apt update && sudo apt upgrade silversearcher-ag

# Update rg (snap)
sudo snap refresh ripgrep

# Update ack
sudo apt update && sudo apt upgrade ack

# Update pt (manual)
# Download latest release from GitHub and follow installation steps
```

### Uninstalling Tools

```bash
# Remove ag
sudo apt remove silversearcher-ag

# Remove rg (snap)
sudo snap remove ripgrep

# Remove ack
sudo apt remove ack

# Remove pt
sudo rm /usr/local/bin/pt
```

---

**Note**: This guide was tested on Ubuntu 24.04 LTS. For other distributions, package names and installation methods may vary. Always refer to your distribution's package manager documentation for the most accurate installation instructions.