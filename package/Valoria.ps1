[CmdletBinding()]
param([string]$Runner, [switch]$Restore)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2
if (!$Runner) {
    Add-Type -AssemblyName System.Windows.Forms
    $dialog = New-Object System.Windows.Forms.OpenFileDialog
    $dialog.Title = 'Valoria Radio - Select vodka.exe / Choisir vodka.exe'
    $dialog.Filter = 'VODKA (vodka.exe)|vodka.exe'
    if ($dialog.ShowDialog() -ne 'OK') { return }
    $Runner = Split-Path -Parent $dialog.FileName
}
$root = (Get-Item -LiteralPath $Runner).FullName
if (!(Test-Path -LiteralPath "$root\vodka.exe" -PathType Leaf)) { throw 'Select the folder containing vodka.exe.' }
if (Get-Process -Name vodka -ErrorAction SilentlyContinue) { throw 'Close the game first. Ferme le jeu.' }
$plugins = Join-Path $root 'plugins'
$data = Join-Path $plugins 'gta6-custom-radio'
$backup = Join-Path $root 'Valoria-Radio-backup-1.0.0'
$old = Join-Path $backup 'before'
$assets = Join-Path $PSScriptRoot 'plugins'
$asi = 'gta6-custom-radio.asi'
$hash = '94829870A2739B89F17D245D1A17F41F1CA95623EEC6077C45774838A948027C'
function Ensure-Directory($path) { [void][IO.Directory]::CreateDirectory($path) }
function Write-Text($path,$value) { [IO.File]::WriteAllText($path,$value,[Text.UTF8Encoding]::new($false)) }
function Assert-Plain($path) {
    if ((Test-Path -LiteralPath $path) -and ((Get-Item -Force -LiteralPath $path).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw "Linked folder or file. Use manual installation: $path"
    }
}
foreach ($p in @($plugins,$data,"$data\stations","$data\fonts",$backup,$old)) { Assert-Plain $p }
$files = @(
    'gta6-custom-radio\radio.ini','gta6-custom-radio\streams.txt',
    'gta6-custom-radio\.installed-version','gta6-custom-radio\SOURCE.txt',
    'gta6-custom-radio\stations\01-Skyrock','gta6-custom-radio\stations\02-NRJ',
    'gta6-custom-radio\stations\03-France','gta6-custom-radio\stations\04-Monde',
    $asi
)
foreach ($f in $files) { Assert-Plain "$plugins\$f" }
function Restore-Radio {
    if (!(Test-Path -LiteralPath "$backup\ready.txt" -PathType Leaf)) { throw "No backup: $backup" }
    $after = Join-Path $backup ('after-' + [guid]::NewGuid().ToString('N'))
    foreach ($f in $files) {
        $dst = Join-Path $plugins $f
        if (Test-Path -LiteralPath $dst) {
            Ensure-Directory (Split-Path -Parent "$after\$f")
            if ([IO.Directory]::Exists($dst)) { [IO.Directory]::Move($dst,"$after\$f") }
            else { [IO.File]::Move($dst,"$after\$f") }
        }
        if (Test-Path -LiteralPath "$old\$f") { Copy-Item -LiteralPath "$old\$f" -Destination $dst }
    }
    $archive = "$backup-$(Get-Date -Format yyyyMMdd-HHmmss-fff)"
    [IO.Directory]::Move($backup,$archive)
    Write-Host "Restored / Restauration terminee. Archive: $archive"
}
if ($Restore) {
    if ((Test-Path -LiteralPath "$plugins\$asi") -and (Get-FileHash -LiteralPath "$plugins\$asi").Hash -ne $hash) {
        throw 'A different plugin is now installed. Restore manually from the backup.'
    }
    Restore-Radio
    return
}
foreach ($f in @('vise_core.dll','xinput1_4.dll','profiles\1.0.2.1.json','profiles\natives.1.0.2.1.json','plugins\vise-textures.asi')) {
    if (!(Test-Path -LiteralPath "$root\$f" -PathType Leaf)) { throw "Missing $f. Install the complete VISE Windows bundle first." }
}
if ((Get-FileHash -LiteralPath "$assets\$asi").Hash -ne $hash) { throw 'Unexpected ASI checksum. Download the release again.' }
if (Test-Path -LiteralPath $backup) { throw "Existing installation or backup: $backup" }
if ((Test-Path -LiteralPath "$plugins\$asi") -and (Get-FileHash -LiteralPath "$plugins\$asi").Hash -eq $hash) {
    throw 'Valoria Radio 1.0.0 is already installed.'
}
foreach ($f in $files) {
    if (!(Test-Path -LiteralPath "$assets\$f")) { throw "Incomplete package: $f" }
    if ($f.Contains('\stations\') -and (Test-Path -LiteralPath "$plugins\$f")) { throw "Station already exists: $f" }
    if (Test-Path -LiteralPath "$plugins\$f" -PathType Container) { throw "Unexpected directory: $f" }
}
$ini = [IO.File]::ReadAllText("$assets\gta6-custom-radio\radio.ini")
if (Test-Path -LiteralPath "$data\radio.ini") {
    $ini = [IO.File]::ReadAllText("$data\radio.ini")
    foreach ($pair in 'mode=wheel','game_sound=1','separate_stations=1','show_custom=1') {
        $key = $pair.Split('=')[0]
        $pattern = "(?im)^[ \t]*$key[ \t]*=[^\r\n]*"
        if ($ini -match $pattern) { $ini = $ini -replace $pattern,$pair }
        else { $ini += "`r`n$pair`r`n" }
    }
}
$streams = [IO.File]::ReadAllText("$assets\gta6-custom-radio\streams.txt")
if (Test-Path -LiteralPath "$data\streams.txt") {
    $existing = [IO.File]::ReadAllText("$data\streams.txt")
    foreach ($line in ($streams -split '\r?\n')) {
        if ($line -match '=(https://.+)$' -and $existing.Contains($Matches[1])) {
            throw 'One of the live stations already exists. See the manual merge instructions.'
        }
    }
    $streams += "`r`n" + $existing
}
Ensure-Directory "$old\gta6-custom-radio"
foreach ($f in $files) {
    if (Test-Path -LiteralPath "$plugins\$f" -PathType Leaf) {
        Copy-Item -LiteralPath "$plugins\$f" -Destination "$old\$f"
        if ((Get-FileHash -LiteralPath "$old\$f").Hash -ne (Get-FileHash -LiteralPath "$plugins\$f").Hash) {
            throw "Could not verify backup: $f"
        }
    }
}
Ensure-Directory "$data\stations"
Ensure-Directory "$data\music"
Ensure-Directory "$data\fonts"
foreach ($f in 'Barlow-SemiBold.ttf','BarlowCondensed-Bold.ttf','barlow-OFL.txt') {
    if (!(Test-Path -LiteralPath "$data\fonts\$f")) { Copy-Item -LiteralPath "$assets\gta6-custom-radio\fonts\$f" -Destination "$data\fonts\$f" }
}
if (!(Test-Path -LiteralPath "$data\youtube.txt")) { Copy-Item -LiteralPath "$assets\gta6-custom-radio\youtube.txt" -Destination $data }
Write-Text "$backup\ready.txt" 'Valoria Radio v1.0.0'
try {
    foreach ($f in $files) {
        $dst=Join-Path $plugins $f
        if ($f -eq 'gta6-custom-radio\radio.ini') { Write-Text $dst $ini }
        elseif ($f -eq 'gta6-custom-radio\streams.txt') { Write-Text $dst $streams }
        else { Copy-Item -LiteralPath "$assets\$f" -Destination $dst -Recurse -Force }
    }
    if ((Get-FileHash -LiteralPath "$plugins\$asi").Hash -ne $hash) { throw 'ASI verification failed' }
} catch {
    Restore-Radio
    throw
}
Write-Host "Valoria Radio 1.0.0 installed / Installation terminee. Backup: $backup"
