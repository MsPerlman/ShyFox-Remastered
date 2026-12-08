# ShyFox Remastered installer for Windows
# copies the theme into your firefox profile so you do not have to find a folder named after a random string
#
# usage from the repository folder
#   powershell -ExecutionPolicy Bypass -File install.ps1
#   powershell -ExecutionPolicy Bypass -File install.ps1 -Accent red
#   powershell -ExecutionPolicy Bypass -File install.ps1 -ProfilePath "C:\path\to\profile"

param(
    [string]$ProfilePath = "",
    [ValidateSet("blue", "red", "purple", "green", "orange", "pink")]
    [string]$Accent = "",
    [switch]$NoUserJs
)

$ErrorActionPreference = "Stop"
$src = $PSScriptRoot

# same colors as the extension presets or internal pages and toolbars start arguing
$accents = @{ blue = "#3584E4"; red = "#FA1E4E"; purple = "#9141AC"; green = "#2EC27E"; orange = "#FF7800"; pink = "#E66197" }

if (-not (Test-Path "$src\chrome\userChrome.css")) {
    Write-Host "Run this script from the ShyFox Remastered folder (the one that contains the chrome folder)." -ForegroundColor Red
    exit 1
}

# find the profile firefox actually opens
# the install section wins because the profile marked default is often some leftover nobody uses
if (-not $ProfilePath) {
    $root = Join-Path $env:APPDATA "Mozilla\Firefox"
    $ini = Join-Path $root "profiles.ini"
    if (-not (Test-Path $ini)) {
        Write-Host "No Firefox profile found. Start Firefox once, close it, then run this again." -ForegroundColor Red
        exit 1
    }

    $sections = @{}; $current = $null
    foreach ($line in Get-Content $ini) {
        if ($line -match '^\[(.+)\]$') { $current = $Matches[1]; $sections[$current] = @{} }
        elseif ($current -and $line -match '^([^=]+)=(.*)$') { $sections[$current][$Matches[1]] = $Matches[2] }
    }

    $rel = $null
    $install = $sections.Keys | Where-Object { $_ -like "Install*" } | Select-Object -First 1
    if ($install) { $rel = $sections[$install]["Default"] }
    if (-not $rel) {
        $p = $sections.Values | Where-Object { $_["Default"] -eq "1" -and $_["Path"] } | Select-Object -First 1
        if ($p) { $rel = $p["Path"] }
    }
    if (-not $rel) {
        Write-Host "Could not tell which profile Firefox uses. Pass it with -ProfilePath (see about:support, Profile Folder)." -ForegroundColor Red
        exit 1
    }

    # install entries are always relative and profile entries only say so with IsRelative
    if ([System.IO.Path]::IsPathRooted($rel)) { $ProfilePath = $rel }
    else { $ProfilePath = Join-Path $root ($rel -replace '/', '\') }
}

if (-not (Test-Path $ProfilePath)) {
    Write-Host "Profile folder not found: $ProfilePath" -ForegroundColor Red
    exit 1
}

Write-Host "Profile: $ProfilePath"

# firefox rewrites prefs on exit and would happily undo half of this
if (Get-Process firefox -ErrorAction SilentlyContinue) {
    Write-Host "Firefox is running. Close it and run this again." -ForegroundColor Yellow
    exit 1
}
$stamp = Get-Date -Format "yyyyMMdd-HHmmss"

# old chrome folder goes into a backup because someone always had a userChrome they loved
$chrome = Join-Path $ProfilePath "chrome"
if (Test-Path $chrome) {
    $backup = "$chrome-backup-$stamp"
    Move-Item $chrome $backup
    Write-Host "Backed up the old chrome folder to $backup"
}
Copy-Item -Recurse "$src\chrome" $chrome
Write-Host "Copied the theme."

if (-not $NoUserJs) {
    $userJs = Join-Path $ProfilePath "user.js"
    if (Test-Path $userJs) {
        Copy-Item $userJs "$userJs.backup-$stamp"
        Write-Host "Backed up the old user.js to user.js.backup-$stamp"
    }
    Copy-Item "$src\user.js" $userJs -Force
    Write-Host "Copied user.js."
}

# internal pages cannot read what the extension picks so the accent gets written straight into the file
if ($Accent) {
    $vars = Join-Path $chrome "ShyFox\shy-variables.css"
    $css = [System.IO.File]::ReadAllText($vars)
    $css = [regex]::new('--shy-accent-color: #[0-9A-Fa-f]{6};').Replace($css, "--shy-accent-color: $($accents[$Accent]);", 1)
    [System.IO.File]::WriteAllText($vars, $css)
    Write-Host "Accent set to $Accent for the toolbars and internal pages."
}

Write-Host ""
Write-Host "Done. Start Firefox." -ForegroundColor Green
Write-Host "If the tabs show as a slim strip of icons, click the sidebar button at the top left."
Write-Host "For the settings button, install the ShyFox Settings extension (see README)."
