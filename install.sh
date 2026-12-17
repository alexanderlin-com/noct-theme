#!/bin/sh
# Install Noct (dark) and Lux (light) for one or more apps.
#
# Copies theme files into place. It never edits your app settings: it prints
# the line to add instead. An existing file that differs is backed up first.

set -eu

VSCE_VERSION=4.1.1

root=$(cd "$(dirname "$0")" && pwd)
config=${XDG_CONFIG_HOME:-$HOME/.config}
dry_run=false

usage() {
    cat <<EOF
Usage: ./install.sh [--dry-run] APP...

Apps: nvim, kitty, wezterm, vscode, or all (every one of these it finds)

  --dry-run   show what would happen without changing anything
EOF
}

run() {
    if $dry_run; then
        echo "  would run: $*"
    else
        "$@"
    fi
}

# "set -e" has no effect inside functions called with "||", as these are, so
# each step checks for failure itself.

# copy SOURCE DESTINATION
copy() {
    if [ -e "$2" ] && cmp -s "$1" "$2"; then
        echo "  already up to date: $2"
        return
    fi
    run mkdir -p "$(dirname "$2")" || return 1
    if [ -e "$2" ]; then
        run cp -p "$2" "$2.bak.$(date +%Y%m%d%H%M%S)" || return 1
    fi
    run cp "$1" "$2" || return 1
    $dry_run || echo "  installed: $2"
}

found() {
    case $1 in
        vscode) command -v code >/dev/null 2>&1 ;;
        *) command -v "$1" >/dev/null 2>&1 || [ -d "$config/$1" ] ;;
    esac
}

install_nvim() {
    for theme in noct lux; do
        copy "$root/colors/$theme.lua" "$config/nvim/colors/$theme.lua" || return 1
    done
    echo "  to use it, add to $config/nvim/init.lua:"
    echo '    vim.cmd.colorscheme("noct")    -- or "lux"'
}

install_kitty() {
    for theme in noct lux; do
        copy "$root/extras/kitty/$theme.conf" "$config/kitty/$theme.conf" || return 1
    done
    echo "  to use it, add to the end of $config/kitty/kitty.conf:"
    echo '    include noct.conf    (or lux.conf)'
}

install_wezterm() {
    for theme in noct lux; do
        copy "$root/extras/wezterm/$theme.toml" "$config/wezterm/colors/$theme.toml" || return 1
    done
    echo "  to use it, add to your WezTerm config, before 'return config':"
    echo '    config.color_scheme = "Noct"    -- or "Lux"'
}

install_vscode() {
    for tool in code npx; do
        if ! command -v "$tool" >/dev/null 2>&1; then
            echo "  error: '$tool' was not found on your PATH" >&2
            return 1
        fi
    done
    vsix="$root/vscode/noct-theme.vsix"
    (
        run cd "$root/vscode" &&
            run npx --yes "@vscode/vsce@$VSCE_VERSION" package --out "$vsix"
    ) || return 1
    run code --install-extension "$vsix" --force || return 1
    for old in noct-theme alexanderlin.noct-theme-0.1.0; do
        if [ -d "$HOME/.vscode/extensions/$old" ]; then
            echo "  old copy found, delete it: $HOME/.vscode/extensions/$old"
        fi
    done
    echo "  to use it, run 'Preferences: Color Theme' and choose Noct or Lux"
}

apps=
for arg in "$@"; do
    case $arg in
        --dry-run) dry_run=true ;;
        -h | --help) usage; exit 0 ;;
        nvim | kitty | wezterm | vscode) apps="$apps $arg" ;;
        all)
            for app in nvim kitty wezterm vscode; do
                if found "$app"; then apps="$apps $app"; fi
            done
            ;;
        *) echo "unknown app or option: $arg" >&2; usage >&2; exit 2 ;;
    esac
done

if [ -z "$apps" ]; then
    usage >&2
    exit 2
fi

status=0
for app in $apps; do
    echo "$app"
    "install_$app" || status=1
done
exit $status
