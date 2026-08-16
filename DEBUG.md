# SQL Connection Debugging Guide

You're getting "No SQL Connections defined" - let's debug this step by step.

## Quick Test (Do This First!)

1. **Open Emacs** (don't restart yet)
2. **Press:** `M-x load-file RET`
3. **Enter:** `~/projects/myemacs/manual-setup.el RET`
4. **Check Messages buffer:** `SPC b m` (or `M-x messages-buffer`)
5. **Try:** `M-x sql-connect`

**If this works**, it means:
- ✓ SQL mode works
- ✓ Connections work when set manually
- ✗ Something in your .spacemacs is preventing them from loading

**If this doesn't work**, there's a deeper issue.

## Debugging Steps

### Step 1: Check for Errors in Messages Buffer

1. Restart Emacs
2. **Immediately** press: `SPC b m` (or `M-x messages-buffer`)
3. Look for any ERROR messages
4. Copy any errors you see

Common errors:
- "Symbol's function definition is void: ..."
- "Cannot open load file: ..."
- "Wrong type argument: ..."

### Step 2: Test .spacemacs Syntax

Run this in your terminal:

```bash
cd ~/projects/myemacs
emacs --batch \
  --eval "(condition-case err
           (load-file \"$HOME/.spacemacs\")
           (error (message \"ERROR: %s\" err)))" \
  2>&1 | grep -i error
```

If you see errors, there's a syntax problem.

### Step 3: Check if SQL Layer is Loaded

In Emacs, press: `M-:` (that's M-shift-semicolon)

Type: `(featurep 'sql)`

Press: `RET`

- If it says `t` → SQL is loaded ✓
- If it says `nil` → SQL is NOT loaded ✗

### Step 4: Check if sql-connection-alist Exists

Press: `M-:`

Type: `sql-connection-alist`

Press: `RET`

- If you see a list of connections → It's defined! ✓
- If you see `nil` or error → Not defined ✗

### Step 5: Force Load the Configuration

Try this in Emacs:

```elisp
;; Press: M-:
;; Paste this and press RET:

(progn
  (require 'sql)
  (defun my-sql-get-password (host port user)
    (require 'auth-source)
    (let ((auth-info (auth-source-search :host host :port port :user user :require '(:secret))))
      (if auth-info (funcall (plist-get (car auth-info) :secret)) nil)))
  (setq sql-connection-alist
        '((edchat-azure-dev
           (sql-product 'ms)
           (sql-server "nswedu-dev-da-edchat-default-sql.database.windows.net,1433")
           (sql-user "edchatapi")
           (sql-database "nswedu-dev-da-edchat-default-sqldb")))))
```

Then try: `M-x sql-connect`

If this works, your .spacemacs isn't loading the SQL config properly.

## Common Issues & Fixes

### Issue 1: Syntax Error in .spacemacs

**Symptom:** Emacs loads but many things don't work

**Fix:** Check for unmatched parentheses

```bash
# Count open and close parens
grep -o '(' ~/.spacemacs | wc -l
grep -o ')' ~/.spacemacs | wc -l
# These numbers should match!
```

### Issue 2: Package Not Installed

**Symptom:** "Cannot open load file: sql"

**Fix:**

1. Press: `SPC f e d` (go to .spacemacs)
2. Find: `dotspacemacs-configuration-layers`
3. Make sure `sql` is in the list:

```elisp
dotspacemacs-configuration-layers
'(sql    ;; ← Should be here
  python
  ...)
```

4. Save and press: `SPC f e R`

### Issue 3: Config Loads But Connections Don't Show

**Symptom:** Everything seems fine but `sql-connect` says "No connections"

**Try:**

```bash
# Make a backup
cp ~/.spacemacs ~/.spacemacs.backup

# Try the minimal version
cp ~/projects/myemacs/manual-setup.el ~/.emacs.d/init-sql.el

# Add to bottom of .spacemacs before the last closing paren:
(load-file "~/.emacs.d/init-sql.el")
```

## Last Resort: Minimal Test

Create `~/test-sql.el`:

```elisp
(require 'sql)
(setq sql-connection-alist
      '((test-connection
         (sql-product 'ms)
         (sql-server "localhost")
         (sql-user "sa")
         (sql-database "master"))))
```

Then in terminal:

```bash
emacs ~/test-sql.el
```

Press: `M-x eval-buffer`
Press: `M-x sql-connect`

Should show: `test-connection`

## What to Report Back

Please tell me:

1. **Result of manual-setup.el test:** Did it work?
2. **Errors in Messages buffer:** Any errors when Emacs starts?
3. **Result of `(featurep 'sql)`:** Does it say `t` or `nil`?
4. **Result of `sql-connection-alist`:** What does it show?

With this info I can pinpoint the exact problem!
