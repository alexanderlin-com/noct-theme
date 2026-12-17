# Noct Theme

A cyber pastel dark theme for VS Code, Neovim, kitty, WezTerm and Windows
Terminal.

## Install

```sh
git clone https://github.com/alexanderlin-com/noct-theme
cd noct-theme
./install.sh all
```

This installs Noct for each of VS Code, Neovim, kitty and WezTerm that it finds
on macOS or Linux. To choose, name them: `./install.sh nvim kitty`. Add
`--dry-run` to see what it would do first.

The script copies theme files and prints the setting that turns each one on. It
does not edit your settings, and it backs up any older Noct file it replaces.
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

The background is transparent, so Neovim shows your terminal's background.

### Windows

**Windows Terminal:** open `settings.json` from the settings page. Paste the
contents of [noct.json](extras/windows-terminal/noct.json) into the `schemes`
array, then set the scheme for your profiles:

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

## Changing colors

Every color is defined in [palette.json](palette.json). Edit it, then rebuild
all the themes:

```sh
python3 scripts/build.py
```

To change which color is used where, edit the files in `templates/` and
rebuild. Do not edit `colors/`, `extras/` or `vscode/themes/` directly, because
the build overwrites them.

## License

[Apache 2.0](LICENSE). The VS Code theme is derived from Material Theme; see
[NOTICE](NOTICE).
