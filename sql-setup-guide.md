# SQL Connection Setup Guide

This guide helps you set up secure password storage for MS SQL Server connections in Spacemacs.

## Quick Setup (3 methods - choose one)

### Method 1: Plain Text Authinfo (Easiest)

Good for: Local development, learning

1. Create the authinfo file:
```bash
cat > ~/.authinfo << 'EOF'
machine localhost port 1433 login sa password YourPassword123
EOF
```

2. Set proper permissions:
```bash
chmod 600 ~/.authinfo
```

3. Restart Emacs and run: `M-x sql-connect RET my-mssql-local RET`

### Method 2: Encrypted Authinfo (Recommended)

Good for: Production credentials, shared machines

1. Install GPG if not already installed:
```bash
brew install gnupg
```

2. Create encrypted authinfo:
```bash
cat > ~/.authinfo << 'EOF'
machine localhost port 1433 login sa password YourPassword123
EOF

gpg --symmetric --cipher-algo AES256 ~/.authinfo
rm ~/.authinfo  # Delete unencrypted version
```

3. Emacs will prompt for GPG password when connecting

### Method 3: Environment Variables

Good for: CI/CD, containerized environments

1. Add to your `~/.zshrc`:
```bash
export MSSQL_SA_PASSWORD="YourPassword123"
```

2. Update `.spacemacs` connection to use:
```elisp
(sql-password (getenv "MSSQL_SA_PASSWORD"))
```

3. Restart your terminal and Emacs

## Testing Your Connection

1. Open Emacs
2. Press: `SPC SPC` (or `M-x`)
3. Type: `sql-connect`
4. Choose: `my-mssql-local`
5. You should see a SQL buffer connected to your database

## Troubleshooting

### "Cannot find password"
- Check that your authinfo file exists: `ls -la ~/.authinfo*`
- Verify the format matches exactly (no extra spaces)
- Check file permissions: `chmod 600 ~/.authinfo`

### "sqlcmd not found"
Install MS SQL tools:
```bash
brew install microsoft/mssql-release/mssql-tools18
```

### GPG prompts too often
Add to `~/.gnupg/gpg-agent.conf`:
```
default-cache-ttl 86400
max-cache-ttl 86400
```

## Adding More Connections

### In ~/.authinfo (or ~/.authinfo.gpg before encrypting):
```
machine localhost port 1433 login sa password LocalPassword123
machine prod-db.example.com port 1433 login produser password ProdPassword456
machine dev-db.example.com port 1433 login devuser password DevPassword789
```

### In .spacemacs sql-connection-alist:
```elisp
(my-mssql-prod
 (sql-product 'ms)
 (sql-server "prod-db.example.com,1433")
 (sql-user "produser")
 (sql-database "production")
 (sql-password (my-sql-get-password "prod-db.example.com" "1433" "produser")))
```

## Security Best Practices

1. ✅ Use `~/.authinfo.gpg` (encrypted) for production credentials
2. ✅ Use `chmod 600` on authinfo files
3. ✅ Add `.authinfo` to your global `.gitignore`
4. ✅ Don't commit authinfo files to version control
5. ✅ Use different passwords for dev/prod environments

## Example Workflow

```bash
# 1. Start Emacs
emacs

# 2. Connect to database
# Press: SPC SPC sql-connect RET my-mssql-local RET

# 3. Run queries in the SQL buffer
SELECT * FROM sys.tables;

# 4. Send query to database
# Press: C-c C-c (while cursor is on the query)

# 5. See results in the SQL output buffer
```

## See Also

- Main documentation: `CLAUDE.md`
- Spacemacs SQL layer: https://develop.spacemacs.org/layers/+tools/sql/README.html
- Emacs authinfo: https://www.gnu.org/software/emacs/manual/html_node/auth/index.html
