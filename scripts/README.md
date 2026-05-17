# Scripts

## Authentication

GitHub now requires a Personal Access Token (PAT) instead of a password for Git operations.

### Step 1: Create a Personal Access Token

1. Go to [GitHub Settings > Developer settings > Personal access tokens](https://github.com/settings/tokens)
2. Click "Generate new token" (classic) or "New token (classic)"
3. Give it a name (e.g., "Hermes Skins")
4. Select scopes:
   - `repo` (full control of private repositories) - or
   - `public_repo` (access to public repositories) - since `greengoblin` is likely public
5. Click "Generate token"
6. Copy the token (it will be shown once!)

### Step 2: Update Credentials

Edit `~/.git-credentials` and replace the password with your token:

```bash
# Current format (with password):
https://j077yr0ger:Twilight5-Satisfied2-Thread5-Roman1-Vocally5@github.com

# New format (with token):
https://j077yr0ger:your-github-token-here@github.com
```

For example:
```bash
echo "https://j077yr0ger:ghp_abc123def456ghi789jkl012mno345pqr678@github.com" > ~/.git-credentials
```

### Step 3: Push Your Changes

```bash
cd /root/hermes-skins
git push -u origin master
```

## Alternative: Using Git Credential Helper

The credentials will be stored in `~/.git-credentials` for future pushes without re-authentication.
