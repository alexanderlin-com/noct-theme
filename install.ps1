<#
.SYNOPSIS
    Install Noct (dark) and Lux (light) on Windows.

.DESCRIPTION
    Copies theme files into place. It never edits your app settings: it
    prints the setting to change instead. An existing file that differs is
    backed up first.

    Apps: vscode, terminal (Windows Terminal), nvim, wezterm, or all (every
    one of these it finds).

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\install.ps1 all

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\install.ps1 -DryRun vscode terminal
#>

param(
    [switch]$DryRun,
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Apps
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2

$VsceVersion = '4.1.1'
$Root = $PSScriptRoot
$Themes = @('noct', 'lux')
$AllApps = @('vscode', 'terminal', 'nvim', 'wezterm')

function Join-Parts {
    # Works in Windows PowerShell 5.1, where Join-Path takes only two parts.
    [IO.Path]::Combine([string[]]$args)
}

function Show-Usage {
    Write-Host @'
Usage: install.ps1 [-DryRun] APP...

Apps: vscode, terminal (Windows Terminal), nvim, wezterm,
      or all (every one of these it finds)

  -DryRun   show what would happen without changing anything
'@
}

function Find-Command([string[]]$Names) {
    Get-Command $Names -CommandType Application -ErrorAction SilentlyContinue |
        Select-Object -First 1
}

function Copy-Theme([string]$Source, [string]$Destination) {
    $exists = Test-Path -LiteralPath $Destination
    if ($exists -and
        (Get-FileHash -LiteralPath $Source).Hash -eq
        (Get-FileHash -LiteralPath $Destination).Hash) {
        Write-Host "  already up to date: $Destination"
        return
    }

    $folder = Split-Path -Parent $Destination
    $backup = "$Destination.bak.$(Get-Date -Format yyyyMMddHHmmss)"
    if ($DryRun) {
        if ($exists) { Write-Host "  would back up: $Destination" }
        Write-Host "  would install: $Destination"
        return
    }

    New-Item -ItemType Directory -Force -Path $folder | Out-Null
    if ($exists) { Copy-Item -LiteralPath $Destination -Destination $backup }
    Copy-Item -LiteralPath $Source -Destination $Destination -Force
    Write-Host "  installed: $Destination"
}

function Test-App([string]$App) {
    switch ($App) {
        'vscode' {
            return [bool](Find-Command @('code.cmd', 'code'))
        }
        'terminal' {
            $packages = Join-Parts $env:LOCALAPPDATA 'Packages'
            return [bool](Find-Command @('wt.exe', 'wt')) -or
                [bool](Get-ChildItem -Path $packages -Filter 'Microsoft.WindowsTerminal*' -ErrorAction SilentlyContinue)
        }
        'nvim' {
            return [bool](Find-Command @('nvim.exe', 'nvim')) -or
                (Test-Path (Join-Parts $env:LOCALAPPDATA 'nvim'))
        }
        'wezterm' {
            return [bool](Find-Command @('wezterm.exe', 'wezterm')) -or
                (Test-Path (Join-Parts $HOME '.config' 'wezterm')) -or
                (Test-Path (Join-Parts $HOME '.wezterm.lua'))
        }
    }
    return $false
}

function Install-VSCode {
    $manifest = Get-Content -Raw -LiteralPath (Join-Parts $Root 'vscode' 'package.json') |
        ConvertFrom-Json
    $id = "$($manifest.publisher).$($manifest.name)"
    $extensions = Join-Parts $HOME '.vscode' 'extensions'
    $code = Find-Command @('code.cmd', 'code')
    $npx = Find-Command @('npx.cmd', 'npx')

    if ($code -and $npx) {
        # Package the extension and install it the normal way.
        $vsix = Join-Parts $Root 'vscode' 'noct-theme.vsix'
        if ($DryRun) {
            Write-Host "  would package and install: $vsix"
        }
        else {
            Push-Location (Join-Parts $Root 'vscode')
            try {
                & $npx.Source --yes "@vscode/vsce@$VsceVersion" package --out $vsix
                if ($LASTEXITCODE -ne 0) { throw 'packaging the extension failed' }
            }
            finally {
                Pop-Location
            }
            & $code.Source --install-extension $vsix --force
            if ($LASTEXITCODE -ne 0) { throw 'VS Code could not install the extension' }
        }
    }
    else {
        # Without Node.js, copy the extension's files where VS Code finds them.
        Write-Host '  Node.js or the code command was not found, so copying the files instead'
        $target = Join-Parts $extensions "$id-$($manifest.version)"
        $files = @('package.json', 'README.md', 'LICENSE', 'NOTICE')
        $files += $Themes | ForEach-Object { Join-Parts 'themes' "$_-color-theme.json" }
        foreach ($file in $files) {
            Copy-Theme (Join-Parts $Root 'vscode' $file) (Join-Parts $target $file)
        }
        Write-Host '  restart VS Code to load it'
    }

    foreach ($old in @('noct-theme', "$id-0.1.0", 'your_publisher_id.noct-theme-0.1.0')) {
        $path = Join-Parts $extensions $old
        if (Test-Path -LiteralPath $path) {
            Write-Host "  old copy found, delete it: $path"
        }
    }
    Write-Host "  to use it, run 'Preferences: Color Theme' and choose Noct or Lux"
}

function Install-Terminal {
    # Windows Terminal loads color schemes from fragment files in this folder.
    $folder = Join-Parts $env:LOCALAPPDATA 'Microsoft' 'Windows Terminal' 'Fragments' 'Noct'
    foreach ($theme in $Themes) {
        $source = Join-Parts $Root 'extras' 'windows-terminal' 'fragments' "$theme.json"
        Copy-Theme $source (Join-Parts $folder "$theme.json")
    }
    Write-Host '  to use it, restart Windows Terminal, then open Settings >'
    Write-Host '  Defaults > Appearance and choose Noct or Lux as the color scheme'
}

function Install-Nvim {
    $folder = Join-Parts $env:LOCALAPPDATA 'nvim' 'colors'
    foreach ($theme in $Themes) {
        Copy-Theme (Join-Parts $Root 'colors' "$theme.lua") (Join-Parts $folder "$theme.lua")
    }
    $init = Join-Parts $env:LOCALAPPDATA 'nvim' 'init.lua'
    Write-Host "  to use it, add to ${init}:"
    Write-Host '    vim.cmd.colorscheme("noct")    -- or "lux"'
}

function Install-Wezterm {
    $folder = Join-Parts $HOME '.config' 'wezterm' 'colors'
    foreach ($theme in $Themes) {
        Copy-Theme (Join-Parts $Root 'extras' 'wezterm' "$theme.toml") (Join-Parts $folder "$theme.toml")
    }
    # On Windows, WezTerm only looks for color schemes next to wezterm.exe.
    Write-Host "  to use it, add to your WezTerm config, before 'return config':"
    Write-Host '    config.color_scheme_dirs = { wezterm.home_dir .. "/.config/wezterm/colors" }'
    Write-Host '    config.color_scheme = "Noct"    -- or "Lux"'
}

$selected = @()
foreach ($arg in @($Apps)) {
    if (-not $arg) { continue }
    switch ($arg) {
        { $AllApps -contains $_ } { $selected += $arg; break }
        'all' {
            $selected += @($AllApps | Where-Object { Test-App $_ })
            break
        }
        '--dry-run' { $DryRun = $true; break }
        { @('help', '-h', '--help', '/?') -contains $_ } { Show-Usage; exit 0 }
        default {
            Write-Host "unknown app or option: $arg"
            Show-Usage
            exit 2
        }
    }
}

if ($selected.Count -eq 0) {
    if (@($Apps) -contains 'all') { Write-Host 'None of the supported apps were found.' }
    else { Show-Usage }
    exit 2
}

$failed = $false
foreach ($app in ($selected | Select-Object -Unique)) {
    Write-Host $app
    try {
        & "Install-$app"
    }
    catch {
        Write-Host "  error: $($_.Exception.Message)" -ForegroundColor Red
        $failed = $true
    }
}
if ($failed) { exit 1 }
