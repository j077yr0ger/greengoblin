# Push Guide

## Current Status

Your repository is ready with all files committed:

- **Repository:** `https://github.com/j077yr0ger/greengoblin`
- **Branch:** `master`
- **Latest Commit:** Add comprehensive PUSH_GUIDE.md
- **Files Committed:** 8 files including the Goblin skin

## Authentication Required

GitHub now requires a **Personal Access Token (PAT)** instead of a password for Git operations over HTTPS.

### Step 1: Create a Personal Access Token

1. Go to: [https://github.com/settings/tokens](https://github.com/settings/tokens)
2. Click **"Generate new token (classic)"**
3. **Name:** `Hermes Skins` (or any descriptive name)
4. **Expiration:** Choose when it expires (or leave "Never")
5. **Scopes:** Select **ALL THREE** of:
   - `repo` - Full control of private repositories (recommended)
   - `public_repo` - Access to public repositories
   - `write:repo_contents` - To push changes to repository contents
6. Click **"Generate token"**
7. **Copy the token!** It starts with `ghp_` and looks like:
   ```
   ghp_abc123def456ghi789jkl012mno345pqr678stu901
   ```

**Note:** Your current token (`github_pat_11BHFN75Y0...`) is an OAuth-style token. You may need to create a classic PAT starting with `ghp_` for better compatibility.

### Step 2: Update Your Askpass Script

Edit `~/.git-askpass` and replace the placeholder token:

```bash
# Edit: nano ~/.git-askpass
```

Replace the content with:

```
protocol=https
host=github.com
username=j077yr0ger
password=ghp_YOUR_ACTUAL_TOKEN_HERE
```

Replace `ghp_YOUR_ACTUAL_TOKEN_HERE` with the actual token you copied (the classic PAT starting with `ghp_`).

### Step 3: Push Your Changes

Run the push script:

```bash
cd /root/hermes-skins
bash scripts/push.sh
```

Or manually:

```bash
cd /root/hermes-skins
git push -u origin master
```

### Step 4: Verify

Visit your repository in the browser:

```
https://github.com/j077yr0ger/greengoblin
```

You should see your commits and the Goblin skin file!

## Quick Reference

### Check Your Token
```bash
cat ~/.git-askpass
```

### Test Your Credentials
```bash
cd /root/hermes-skins
git push -u origin master
```

### View Repository Status
```bash
cd /root/hermes-skins
git log --oneline
git remote -v
```

## Common Issues

### "Invalid username or token"
- Verify the token starts with `ghp_` (classic PAT)
- Check the token hasn't expired
- Ensure the token has the correct scopes (`repo`, `public_repo`, `write:repo_contents`)

### "Password authentication is not supported"
- Make sure you're using a PAT (starts with `ghp_`)
- Not a regular GitHub password

### "Could not read Username"
- Check `~/.git-askpass` has the correct format
- Ensure the file has executable permissions: `chmod +x ~/.git-askpass`

### "Permission to ... denied" (403 error)
- Your current token might be an OAuth token (`github_pat_`) instead of a classic PAT (`ghp_`)
- Create a new classic PAT with full `repo` scope
- Ensure you're pushing to the correct remote URL

## Next Steps

After successfully pushing:

1. **Use the Goblin skin in Hermes:**
   ```bash
   cp /root/hermes-skins/skins/goblin.yaml ~/.hermes/skins/goblin.yaml
   ```

2. **Activate it:**
   - Edit `~/.hermes/config.yaml`
   - Add: `skin: goblin`

3. **Test it:**
   ```bash
   hermes
   ```

---

**Author:** j077yr0ger  
**Created:** May 2026  
**Last Updated:** May 17, 2026
