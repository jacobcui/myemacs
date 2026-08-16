# Azure SQL Database Connection Setup

## Your Connection Details

**Connection String (from your request):**
```
Server=tcp:nswedu-dev-da-edchat-default-sql.database.windows.net,1433;
Initial Catalog=nswedu-dev-da-edchat-default-sqldb;
User ID=edchatapi;
Password=<YOUR_PASSWORD>;
Encrypt=True;
```

**Parsed Details:**
- **Server**: `nswedu-dev-da-edchat-default-sql.database.windows.net`
- **Port**: `1433`
- **Database**: `nswedu-dev-da-edchat-default-sqldb`
- **Username**: `edchatapi`
- **Password**: (you need to provide this)
- **Encrypt**: `True` (required for Azure SQL)

## Quick Setup (Choose One Method)

### Method 1: Automated Setup (Easiest)

```bash
cd /Users/Jacob.Cui1/projects/myemacs
./setup-azure-sql.sh
```

This script will:
- Prompt for your password
- Add the connection to `~/.authinfo`
- Set proper file permissions

### Method 2: Manual Setup

1. **Create or edit ~/.authinfo:**

```bash
nano ~/.authinfo
```

2. **Add this line** (replace YOUR_PASSWORD with your actual password):

```
machine nswedu-dev-da-edchat-default-sql.database.windows.net port 1433 login edchatapi password YOUR_PASSWORD
```

3. **Save and set permissions:**

```bash
chmod 600 ~/.authinfo
```

## Using the Connection

### In Spacemacs:

1. **Reload configuration:**
   - Press: `SPC f e R` (or restart Emacs)

2. **Connect to database:**
   - Press: `M-x sql-connect` (or `SPC SPC sql-connect`)
   - Choose: `edchat-azure-dev`
   - A SQL buffer will open, connected to your Azure database

3. **Write and execute SQL:**
   ```sql
   SELECT TOP 10 * FROM sys.tables;
   ```
   - Press: `C-c C-c` to execute the query

### Connection Names Available:

- **`my-mssql-local`** - Local SQL Server (localhost:1433)
- **`edchat-azure-dev`** - Azure SQL Database (your connection)

## File Format Reference

### ~/.authinfo Format

The format is space-separated:
```
machine HOSTNAME port PORT login USERNAME password PASSWORD
```

**Example with multiple connections:**
```
machine localhost port 1433 login sa password LocalPassword123
machine nswedu-dev-da-edchat-default-sql.database.windows.net port 1433 login edchatapi password YourAzurePassword
machine prod-server.example.com port 1433 login produser password ProdPassword456
```

**Important:**
- No quotes around values
- Spaces separate fields
- One connection per line
- File must be readable only by you: `chmod 600 ~/.authinfo`

## Troubleshooting

### "Cannot find password" error

Check your authinfo file:
```bash
cat ~/.authinfo
```

Should show a line like:
```
machine nswedu-dev-da-edchat-default-sql.database.windows.net port 1433 login edchatapi password YOUR_PASSWORD
```

### "Login failed" error

- Verify the password is correct
- Check if your IP is allowed in Azure SQL firewall
- Verify the username is `edchatapi` (not `edchatapi@servername`)

### Connection works but LSP doesn't

Make sure sqls is installed:
```bash
brew install sqls
# or
go install github.com/sqls-server/sqls@latest
```

## Security Notes

✅ **DO:**
- Keep `~/.authinfo` with permissions `600` (only you can read/write)
- Use different passwords for dev/prod environments
- Add `.authinfo` to your global `.gitignore`

❌ **DON'T:**
- Commit `~/.authinfo` to version control
- Share your authinfo file
- Use production passwords in local development

## Advanced: Using Encrypted Storage

For extra security, you can encrypt the authinfo file:

```bash
# Install GPG
brew install gnupg

# Encrypt your authinfo
gpg --symmetric --cipher-algo AES256 ~/.authinfo

# This creates ~/.authinfo.gpg
# You can now delete the unencrypted version
rm ~/.authinfo
```

Emacs will automatically use the `.gpg` version and prompt for your GPG password when needed.

## What's Configured

The `.spacemacs` file now has:

1. **SQL connection definition:**
   ```elisp
   (edchat-azure-dev
    (sql-product 'ms)
    (sql-server "nswedu-dev-da-edchat-default-sql.database.windows.net,1433")
    (sql-user "edchatapi")
    (sql-database "nswedu-dev-da-edchat-default-sqldb")
    (sql-password (my-sql-get-password "nswedu-dev-da-edchat-default-sql.database.windows.net" "1433" "edchatapi")))
   ```

2. **LSP sqls configuration:**
   - Configured with `encrypt=true` for Azure SQL
   - Uses same password from authinfo
   - Provides IDE features while editing .sql files

## Next Steps

1. Run the setup script or manually add to ~/.authinfo
2. Restart Emacs
3. Test with: `M-x sql-connect RET edchat-azure-dev RET`
4. Start writing SQL queries!

## See Also

- Main setup guide: `sql-setup-guide.md`
- Project documentation: `CLAUDE.md`
- Spacemacs SQL layer: https://develop.spacemacs.org/layers/+tools/sql/README.html
