param([string]$Package = (Join-Path $PSScriptRoot '..\package'))
$ErrorActionPreference='Stop'
$root=Join-Path ([IO.Path]::GetTempPath()) ('Valoria test ['+[guid]::NewGuid().ToString('N')+']')
function Check($ok,$msg){ if(!$ok){ throw $msg } }
function Fixture($path) { [void][IO.Directory]::CreateDirectory((Split-Path -Parent $path)); [IO.File]::WriteAllText($path,'fixture') }
foreach($n in 'vodka.exe','xinput1_4.dll','vise_core.dll','profiles\1.0.2.1.json','plugins\vise-textures.asi'){ Fixture "$root\$n" }
function Run-Install { & "$Package\Valoria.ps1" -Runner $root }
function Expect-Refusal($reason){
    try { Run-Install } catch { if($_.Exception.Message -like "*$reason*"){return}; throw }
    throw "Expected installer refusal: $reason"
}
Expect-Refusal 'natives.1.0.2.1.json'
Fixture "$root\profiles\natives.1.0.2.1.json"
$radio="$root\plugins\gta6-custom-radio"
$asi="$root\plugins\gta6-custom-radio.asi"
Run-Install
Expect-Refusal 'Existing installation'
$streams=@(Get-Content -LiteralPath "$radio\streams.txt" | Where-Object {$_ -match 'https://'})
$stations=@(Get-ChildItem -LiteralPath "$radio\stations" -File -Recurse -Filter station.ini)
Check ($stations.Count -eq 12 -and $streams.Count -eq 12) 'Wrong station count'
foreach ($f in $stations) {
    $s=Get-Content -LiteralPath $f.FullName
    $name=($s -match '^name=')[0].Substring(5)
    $url=($s -match '^source=stream:')[0].Substring(14)
    Check ("$name=$url" -cin $streams) "Source mismatch: $name"
}
Check ((Get-ChildItem -LiteralPath "$radio\stations" -File -Recurse -Filter logo.png).Count -eq 4) 'Icons'
Check ((Get-ChildItem -LiteralPath "$radio\stations" -File -Recurse -Filter group.ini).Count -eq 2) 'Groups'
& "$Package\Valoria.ps1" -Runner $root -Restore
Check (!(Test-Path -LiteralPath $asi)) 'Clean restore'
Fixture $asi
Fixture "$radio\music\test.txt"
Fixture "$radio\stations\Personal\station.ini"
Fixture "$radio\youtube.txt"
[IO.File]::WriteAllText("$radio\radio.ini","mode=hotkey`r`nvolume=42`r`ngame_sound=0`r`nseparate_stations=0")
[IO.File]::WriteAllText("$radio\streams.txt","Example=https://example.invalid/test")
Run-Install
$cfg=Get-Content -LiteralPath "$radio\radio.ini"
foreach($v in 'mode=wheel','volume=42','game_sound=1','separate_stations=1','show_custom=1'){Check ($v -in $cfg) $v}
Check ('Example=https://example.invalid/test' -in (Get-Content -LiteralPath "$radio\streams.txt")) 'Preserved streams'
& "$Package\Valoria.ps1" -Runner $root -Restore
foreach($file in $asi,"$radio\music\test.txt","$radio\stations\Personal\station.ini","$radio\youtube.txt"){Check ([IO.File]::ReadAllText($file) -eq 'fixture') $file}
Check ('mode=hotkey' -in (Get-Content -LiteralPath "$radio\radio.ini")) 'Original settings'
Check ([IO.File]::ReadAllText("$radio\streams.txt") -eq 'Example=https://example.invalid/test') 'Original streams'
'PASS: missing profile, install, duplicate refusal, stations, upgrade and rollback'
