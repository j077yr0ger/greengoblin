# Hermes Custom Skins

A collection of custom skins for the Hermes CLI interface.

## Available Skins

### Goblin

A dark, goblin-themed skin for Hermes CLI with green accents and goblin-inspired branding.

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

## Contributing

Pull requests are welcome! Please ensure your skins follow the schema and provide screenshots for PRs.

## License

MIT License

## Resources

- [Skin Engine Documentation](https://github.com/joeynyc/hermes-skins/blob/main/SCHEMA.md)
- [Hermes CLI](https://github.com/joeynyc/hermes)
