# Hermes Custom Skins

A collection of custom skins for the Hermes CLI interface.

## Available Skins

### Goblin

A dark, goblin-themed skin for Hermes CLI with green accents and goblin-inspired branding.

**Features:**
- Dark theme with green color palette
- Goblin-themed spinner faces and branding
- Custom tool emojis for visual consistency

**Installation:**
1. Copy the skin file to your active skins directory:
   ```bash
   cp /root/hermes-skins/skins/goblin.yaml ~/.hermes/skins/goblin.yaml
   ```

2. Activate the skin in your config:
   ```bash
   # Edit ~/.hermes/config.yaml and add:
   skin: goblin
   ```

3. Test by launching Hermes:
   ```bash
   hermes
   ```

## Repository Status

**Current Branch:** `master`
**Latest Commit:** Add scripts directory with update-credentials helper

### Authentication

GitHub now requires a Personal Access Token (PAT) instead of a password for Git operations.

To push changes, you need to:

1. **Create a Personal Access Token:**
   - Go to [GitHub Settings > Developer settings > Personal access tokens](https://github.com/settings/tokens)
   - Click "Generate new token" (classic)
   - Give it a name (e.g., "Hermes Skins")
   - Select scopes:
     - `repo` (full control of private repositories) - or
     - `public_repo` (access to public repositories)
   - Click "Generate token"
   - Copy the token (it will be shown once!)

2. **Update Credentials:**
   ```bash
   echo "https://j077yr0ger:YOUR_TOKEN_HERE@github.com" > ~/.git-credentials
   ```

3. **Push Changes:**
   ```bash
   cd /root/hermes-skins
   git push -u origin master
   ```

**Quick Script:**
```bash
bash /root/hermes-skins/scripts/update-credentials.sh
```

This script will guide you through the process interactively.

## Contributing

Pull requests are welcome! Please ensure your skins follow the schema and provide screenshots for PRs.

**Getting Started:**
1. Fork the repository
2. Create a branch from `main`
3. Add your custom skin to `skins/your-skin.yaml`
4. Add a screenshot for your skin
5. Update the README if your skin is being added to the collection
6. Submit a pull request

## Skin Requirements

- Follow the schema defined in `SCHEMA.md`
- Use valid YAML syntax
- Include appropriate color palettes
- Provide descriptive names and descriptions

## Resources

- [Skin Engine Documentation](SCHEMA.md)
- [Hermes CLI](https://github.com/joeynyc/hermes)
- [Skin Engine Code](https://github.com/joeynyc/hermes/blob/main/hermes_cli/skin_engine.py)

## Repository Structure

```
hermes-skins/
├── skins/
│   └── goblin.yaml      # Goblin-themed skin
├── scripts/
│   ├── update-credentials.sh  # Interactive credential updater
│   └── README.md
├── README.md            # This file
├── CONTRIBUTING.md      # Contribution guidelines
├── LICENSE              # MIT License
└── SCHEMA.md            # Complete schema reference
```

## License

MIT License - See [LICENSE](LICENSE) for details.

## Credits

- **Original Template:** Based on the Hermes skin engine from [joeynyc/hermes-skins](https://github.com/joeynyc/hermes-skins)
- **Author:** j077yr0ger
- **Created:** May 2026
