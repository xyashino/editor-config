# Editor config

VSCode/Cursor settings backup. Use with VS Code or Cursor.

## Contents

- **`settings.json`** — Editor preferences (theme, fonts, formatters, key bindings-related options, etc.)
- **`keybindings.json`** — Custom keybindings (e.g. **Ctrl+W W** = expand selection / select current code block; **Ctrl+W** no longer closes the editor).

## Apply

**Cursor:** Copy `settings.json` to `~/.config/Cursor/User/settings.json`. Copy `keybindings.json` to `~/.config/Cursor/User/keybindings.json`.

**VS Code:** Copy `settings.json` to `~/.config/Code/User/settings.json`. Copy `keybindings.json` to `~/.config/Code/User/keybindings.json`.

Or use **Settings Sync** and paste/merge the contents into your user settings.

## Highlights

- **Theme:** Ocean Green: Dark
- **Font:** Monaspace (editor), Fira Code Nerd Font (terminal)
- **Format on save** with Prettier for JS/TS/HTML/CSS/JSON/Vue/Svelte; ESLint + organize imports on save
- **Sidebar:** Right; activity bar hidden; single tab
- **Editor:** Word wrap on, 2-space tabs, trim trailing whitespace, LF line endings

Some options depend on extensions (e.g. Prettier, ESLint, Astro, Svelte, Material Icons). Install the same extensions for full parity.

## Google Antigravity

[**Google Antigravity**](https://antigravity.google/) is Google’s free, AI-powered IDE (announced November 2025). It’s an agent-first development platform built on a VS Code–like foundation, so you can reuse this `settings.json` there: copy it into Antigravity’s user settings to keep the same editor preferences (theme, fonts, formatters, etc.).
