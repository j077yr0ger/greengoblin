# Hermes Skin Schema Reference

This document provides a complete reference for all configurable keys in Hermes skins.

## Top-Level Fields

### Required Fields

| Key | Type | Description |
|-----|------|-------------|
| `name` | string | Unique skin identifier (lowercase, hyphens allowed) |
| `description` | string | Short description for skin listing |

### Optional Fields

| Key | Type | Description | Default |
|-----|------|-------------|---------|
| `colors` | object | Color palette definitions | See below |
| `spinner` | object | Spinner customization | See below |
| `branding` | object | Branding text customization | See below |
| `tool_prefix` | string | Character for tool output lines | `┊` |
| `tool_emojis` | object | Per-tool emoji overrides | See registry |

## Color Palette (colors)

All colors use hex format for Rich markup.

| Key | Type | Description | Example |
|-----|------|-------------|---------|
| `banner_border` | string | Banner panel border color | `#00FF00` |
| `banner_title` | string | Banner title color | `#00FF00` |
| `banner_accent` | string | Banner accent color | `#008000` |
| `banner_dim` | string | Banner dim/secondary color | `#004000` |
| `banner_text` | string | Banner text color | `#FFFFFF` |
| `ui_accent` | string | General UI accent | `#00FF00` |
| `ui_label` | string | UI label color | `#004000` |
| `ui_ok` | string | Success/OK color | `#00FF00` |
| `ui_error` | string | Error color | `#FF0000` |
| `ui_warn` | string | Warning color | `#FFA500` |
| `prompt` | string | Prompt text color | `#00FF00` |
| `input_rule` | string | Input area horizontal rule | `#004000` |
| `response_border` | string | Response box border (ANSI) | `#008000` |
| `status_bar_bg` | string | Status bar background | `#001000` |
| `status_bar_text` | string | Status bar text | `#FFFFFF` |
| `status_bar_strong` | string | Status bar strong text | `#00FF00` |
| `status_bar_dim` | string | Status bar dim text | `#004000` |
| `status_bar_good` | string | Status bar good state | `#00FF00` |
| `status_bar_warn` | string | Status bar warn state | `#FFA500` |
| `status_bar_bad` | string | Status bar bad state | `#FF0000` |
| `status_bar_critical` | string | Status bar critical state | `#800000` |
| `session_label` | string | Session display label | `#004000` |
| `session_border` | string | Session display border | `#004000` |

## Spinner Configuration (spinner)

| Key | Type | Description | Example |
|-----|------|-------------|---------|
| `waiting_faces` | list | Faces shown during API calls | `["(⚔)", "(⛨)"]` |
| `thinking_faces` | list | Faces shown during reasoning | `["(⌁)", "(<>)", "⟪⚔", "⚔⟫"]` |
| `thinking_verbs` | list | Verbs for spinner messages | `["forging", "plotting"]` |
| `wings` | list (optional) | Optional spinner decorations | `[[ "⟪⚔", "⚔⟫" ], [ "⟪▲", "▲⟫" ]]` |

## Branding Configuration (branding)

| Key | Type | Description | Example |
|-----|------|-------------|---------|
| `agent_name` | string | Banner title, status display | `"Goblin Agent"` |
| `welcome` | string | CLI startup message | `"Welcome to Goblin!"` |
| `goodbye` | string | CLI exit message | `"Farewell, adventurer!"` |
| `response_label` | string | Response box header | `" ⚔ Goblin "` |
| `prompt_symbol` | string | Input prompt symbol | `"⚔"` |
| `help_header` | string | Help command header | `"(⚔)? Commands"` |

## Tool Emojis (tool_emojis)

Per-tool emoji overrides. Use the tool name from the registry.

Example:
```yaml
tool_emojis:
  terminal: "⚔"
  web_search: "🔮"
  github: "🌲"
```

## Example Complete Skin

```yaml
name: goblin
description: Dark goblin-themed skin for Hermes CLI
colors:
  banner_border: "#00FF00"
  banner_title: "#00FF00"
  banner_accent: "#008000"
  banner_dim: "#004000"
  banner_text: "#FFFFFF"
  ui_accent: "#00FF00"
  ui_label: "#004000"
  ui_ok: "#00FF00"
  ui_error: "#FF0000"
  ui_warn: "#FFA500"
  prompt: "#00FF00"
  input_rule: "#004000"
  response_border: "#008000"
  status_bar_bg: "#001000"
  status_bar_text: "#FFFFFF"
  status_bar_strong: "#00FF00"
  status_bar_dim: "#004000"
  status_bar_good: "#00FF00"
  status_bar_warn: "#FFA500"
  status_bar_bad: "#FF0000"
  status_bar_critical: "#800000"
  session_label: "#004000"
  session_border: "#004000"
spinner:
  waiting_faces: ["(⚔)", "(⛨)"]
  thinking_faces: ["(⌁)", "(<>)", "⟪⚔", "⚔⟫"]
  thinking_verbs: ["forging", "plotting"]
  wings: [["⟪⚔", "⚔⟫"], ["⟪▲", "▲⟫"]]
branding:
  agent_name: "Goblin Agent"
  welcome: "Welcome to Goblin, adventurer!"
  goodbye: "Farewell, brave hero!"
  response_label: " ⚔ Goblin "
  prompt_symbol: "⚔"
  help_header: "(⚔)? Commands"
tool_prefix: "╎"
tool_emojis:
  terminal: "⚔"
  web_search: "🔮"
  github: "🌲"
```

## Validation

### YAML Syntax
```bash
python3 -c "import yaml; yaml.safe_load(open('skins/your-skin.yaml'))"
```

### Schema Validation
```bash
python3 validate_skins.py
```

## Common Issues

1. **Skin not appearing in list**: Ensure file is `skins/<name>.yaml` (not `skins/<name>/<name>.yaml`)
2. **Color not displaying**: Check hex format (with or without `#` prefix)
3. **Spinner not showing**: Verify `waiting_faces` and `thinking_faces` are non-empty lists
4. **YAML parse error**: Check indentation (2 spaces), no tabs, no inline comments

## Resources

- [Template Skin](https://github.com/joeynyc/hermes-skins/blob/main/template.yaml)
- [Hermes CLI Source](https://github.com/joeynyc/hermes)
- [Skin Engine Code](https://github.com/joeynyc/hermes/blob/main/hermes_cli/skin_engine.py)
