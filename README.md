# Noct Theme

Cyber pastel themes for VS Code, Neovim, kitty, WezTerm and Windows Terminal.

- **Noct** is dark, with a near-black background.
- **Lux** is its light counterpart.

## Install

```sh
git clone https://github.com/alexanderlin-com/noct-theme
cd noct-theme
./install.sh all
```

This installs both themes for each of VS Code, Neovim, kitty and WezTerm that it finds
on macOS or Linux. To choose, name them: `./install.sh nvim kitty`. Add
`--dry-run` to see what it would do first.

The script copies theme files and prints the setting that turns each one on. It
does not edit your settings, and it backs up any older copy it replaces.
VS Code needs Node.js and the `code` command, because the extension is packaged
on your machine.

### Neovim plugin

You can use [lazy.nvim](https://github.com/folke/lazy.nvim) instead of the
script:

```lua
require("lazy").setup({
  {
    "alexanderlin-com/noct-theme",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("noct")
    end,
  },
})
```

Use one or the other: a copy in `~/.config/nvim/colors` takes priority over the
plugin.

For the light theme, use `lux` instead of `noct`. Noct's background is
transparent, so Neovim shows your terminal's background. Lux sets its own.

### Windows

**Windows Terminal:** open `settings.json` from the settings page. Paste the
contents of [noct.json](extras/windows-terminal/noct.json) or
[lux.json](extras/windows-terminal/lux.json) into the `schemes` array, then set
the scheme for your profiles:

```json
"profiles": {
    "defaults": {
        "colorScheme": "Noct"
    }
}
```

**VS Code:**

```sh
cd vscode
npx @vscode/vsce package --out noct-theme.vsix
code --install-extension noct-theme.vsix
```

### Following the system's light or dark mode

VS Code can switch between the two themes. Add this to your settings:

```json
"window.autoDetectColorScheme": true,
"workbench.preferredDarkColorTheme": "Noct",
"workbench.preferredLightColorTheme": "Lux"
```

## Changing colors

Every color is defined in [palettes/noct.json](palettes/noct.json) or
[palettes/lux.json](palettes/lux.json). Edit them, then rebuild all the themes:

```sh
python3 scripts/build.py
```

To change which color is used where, edit the files in `templates/` and
rebuild. Both themes share the same templates. Do not edit `colors/`, `extras/` or `vscode/themes/` directly, because
the build overwrites them.

## License

[Apache 2.0](LICENSE). The VS Code theme is derived from Material Theme; see
[NOTICE](NOTICE).
