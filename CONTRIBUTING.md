# Contributing

Thank you for your interest in contributing!

## Creating a New Skin

1. Create a skin file in the `skins/` directory:
   ```bash
   cp skins/template.yaml skins/your-skin.yaml
   ```

2. Edit the skin file with your custom colors and branding

3. Validate your YAML:
   ```bash
   python3 -c "import yaml; yaml.safe_load(open('skins/your-skin.yaml'))"
   ```

4. Add a screenshot:
   ```bash
   python3 generate_screenshots.py --skin your-skin
   ```

5. Commit and push your changes

## Skin Requirements

- Follow the schema defined in `SCHEMA.md`
- Use valid YAML syntax
- Include appropriate color palettes
- Provide descriptive names and descriptions

## Pull Request Process

1. Fork the repository
2. Create a branch from `main`
3. Make your changes
4. Add a screenshot for your skin
5. Update the README if your skin is being added to the collection
6. Submit a pull request

## Questions?

Feel free to open an issue for questions about skin creation or the schema.
