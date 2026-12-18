# Noct Theme

Cyber pastel themes for VS Code, Neovim, kitty, WezTerm and Windows Terminal.

- **Noct** is dark, with a near-black background.
- **Lux** is its light counterpart.

Both themes are installed together, so you can switch between them at any time.

| App | macOS and Linux | Windows |
| --- | --- | --- |
| [VS Code](#vs-code) | Yes | Yes |
| [Neovim](#neovim) | Yes | Yes |
| [kitty](#kitty) | Yes | No (kitty does not run on Windows) |
| [WezTerm](#wezterm) | Yes | Yes |
| [Windows Terminal](#windows-terminal) | No | Yes |

## Quick install

Get the files first:

```sh
git clone https://github.com/alexanderlin-com/noct-theme
cd noct-theme
```

Then run the installer for your system. It installs both themes for every
supported app it finds.

**macOS and Linux:**

```sh
./install.sh all
```

**Windows**, in PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 all
```

The installers copy theme files into place and print the setting that turns
each one on. They do not change your settings, and they back up any older copy
they replace.

To see what would happen without changing anything, add `--dry-run` on macOS
and Linux, or `-DryRun` on Windows.

`-ExecutionPolicy Bypass` lets this one script run without changing your
system's script policy. On a work computer, check that this is allowed.

## Install one app

Name the app instead of `all`. You can name more than one.

| App | macOS and Linux | Windows |
| --- | --- | --- |
| VS Code | `./install.sh vscode` | `.\install.ps1 vscode` |
| Neovim | `./install.sh nvim` | `.\install.ps1 nvim` |
| kitty | `./install.sh kitty` | |
| WezTerm | `./install.sh wezterm` | `.\install.ps1 wezterm` |
| Windows Terminal | | `.\install.ps1 terminal` |

On Windows, start each command with
`powershell -ExecutionPolicy Bypass -File`, as in the quick install.

Each section below explains how to turn the theme on, and how to install it by
hand if you prefer not to run a script.

### VS Code

**With the installer:** `./install.sh vscode` or `.\install.ps1 vscode`.

If Node.js and the `code` command are available, the installer packages the
extension and installs it. On Windows without Node.js, it copies the
extension's files into place instead; restart VS Code afterwards.

**To turn it on:** run **Preferences: Color Theme** from the Command Palette
and choose **Noct** or **Lux**.

**By hand, with Node.js:**

```sh
cd vscode
npx @vscode/vsce package --out noct-theme.vsix
code --install-extension noct-theme.vsix
```

To install it on another computer, copy `noct-theme.vsix` there and run
**Extensions: Install from VSIX** in VS Code.

**By hand, without Node.js:** copy the `vscode` folder into your extensions
folder, named after the publisher, name and version in
[vscode/package.json](vscode/package.json). For version 0.3.0:

```sh
# macOS and Linux
cp -R vscode ~/.vscode/extensions/alexanderlin.noct-theme-0.3.0
```

```powershell
# Windows
Copy-Item -Recurse vscode "$HOME\.vscode\extensions\alexanderlin.noct-theme-0.3.0"
```

Then restart VS Code.

**To follow your system's light or dark mode,** add this to your VS Code
settings:

```json
"window.autoDetectColorScheme": true,
"workbench.preferredDarkColorTheme": "Noct",
"workbench.preferredLightColorTheme": "Lux"
```

### Neovim

**With the installer:** `./install.sh nvim` or `.\install.ps1 nvim`.

**To turn it on:** add this to your `init.lua`:

```lua
vim.cmd.colorscheme("noct")    -- or "lux"
```

Your `init.lua` is in `~/.config/nvim` on macOS and Linux, and in
`%LOCALAPPDATA%\nvim` on Windows.

**By hand:** copy the files from [colors/](colors/) into your Neovim
configuration:

```sh
# macOS and Linux
mkdir -p ~/.config/nvim/colors
cp colors/noct.lua colors/lux.lua ~/.config/nvim/colors/
```

```powershell
# Windows
New-Item -ItemType Directory -Force "$env:LOCALAPPDATA\nvim\colors"
Copy-Item colors\noct.lua, colors\lux.lua "$env:LOCALAPPDATA\nvim\colors"
```

**As a plugin,** with [lazy.nvim](https://github.com/folke/lazy.nvim), on any
system:

```lua
require("lazy").setup({
  {
    "alexanderlin-com/noct-theme",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("noct")    -- or "lux"
    end,
  },
})
```

Use the plugin or a copy, not both: a copy in your `colors` folder takes
priority over the plugin.

Noct's background is transparent, so Neovim shows your terminal's background.
Lux sets its own.

### kitty

macOS and Linux only.

**With the installer:** `./install.sh kitty`.

**To turn it on:** add this line to the end of `~/.config/kitty/kitty.conf`:

```
include noct.conf
```

Use `lux.conf` for the light theme. Remove any other color settings from
`kitty.conf` first, such as `foreground`, `background` or `color0`, because
settings later in the file win.

Restart kitty, or reload its configuration with **Ctrl+Cmd+,** on macOS or
**Ctrl+Shift+F5** on Linux.

**By hand:**

```sh
cp extras/kitty/noct.conf extras/kitty/lux.conf ~/.config/kitty/
```

### WezTerm

**With the installer:** `./install.sh wezterm` or `.\install.ps1 wezterm`.

**To turn it on:** add this to your WezTerm configuration, before
`return config`:

```lua
config.color_scheme = "Noct"    -- or "Lux"
```

On Windows, WezTerm only looks for color schemes next to `wezterm.exe`, so add
this line as well:

```lua
config.color_scheme_dirs = { wezterm.home_dir .. "/.config/wezterm/colors" }
```

**By hand:**

```sh
# macOS and Linux
mkdir -p ~/.config/wezterm/colors
cp extras/wezterm/noct.toml extras/wezterm/lux.toml ~/.config/wezterm/colors/
```

```powershell
# Windows
New-Item -ItemType Directory -Force "$HOME\.config\wezterm\colors"
Copy-Item extras\wezterm\noct.toml, extras\wezterm\lux.toml "$HOME\.config\wezterm\colors"
```

### Windows Terminal

Windows only.

**With the installer:** `.\install.ps1 terminal`.

The installer adds the themes as a Windows Terminal fragment, a file that
Windows Terminal reads alongside its own settings. Your `settings.json` is not
changed.

**To turn it on:** restart Windows Terminal. Open **Settings**, go to
**Profiles > Defaults > Appearance**, choose **Noct** or **Lux** under
**Color scheme**, and select **Save**.

**By hand, as a fragment:**

```powershell
$fragments = "$env:LOCALAPPDATA\Microsoft\Windows Terminal\Fragments\Noct"
New-Item -ItemType Directory -Force $fragments
Copy-Item extras\windows-terminal\fragments\*.json $fragments
```

**By hand, in settings.json:** open `settings.json` from the bottom of the
Settings page, and paste the contents of
[noct.json](extras/windows-terminal/noct.json) or
[lux.json](extras/windows-terminal/lux.json) into the `schemes` list. Then set
it as the default:

```json
"profiles": {
    "defaults": {
        "colorScheme": "Noct"
    }
}
```

## Updating

Get the latest files, then run the installer again:

```sh
git pull
./install.sh all
```

On Windows, run `.\install.ps1 all` instead. Files that have not changed are
skipped. Then restart or reload each app.

## Troubleshooting

**The theme does not change.** Check that the app is set to use it, as in the
"To turn it on" steps above. For kitty, check that no color settings come after
the `include` line.

**Noct appears twice in VS Code.** An old copy is still installed. The
installer prints its location; delete that folder and restart VS Code.

**The script will not run on Windows.** Run it with
`powershell -ExecutionPolicy Bypass -File`, as shown above. If your
organization blocks this, use the "By hand" steps instead.

**`install.sh` fails in Git Bash with errors about `\r`.** The repository was
cloned before line endings were fixed. Delete the folder and clone it again.

## Changing colors

Every color is defined in [palettes/noct.json](palettes/noct.json) or
[palettes/lux.json](palettes/lux.json). Edit them, then rebuild all the themes:

```sh
python3 scripts/build.py
```

On Windows, use `python` or `py` instead of `python3`.

To change which color is used where, edit the files in `templates/` and
rebuild. Both themes share the same templates. Do not edit `colors/`, `extras/`
or `vscode/themes/` directly, because the build overwrites them.

## License

[Apache 2.0](LICENSE). The VS Code theme is derived from Material Theme; see
[NOTICE](NOTICE).
