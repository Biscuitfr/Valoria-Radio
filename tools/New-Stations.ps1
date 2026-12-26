# Run in a clean source checkout to rebuild the station templates.
$ErrorActionPreference='Stop'
function New-Directory([string]$Path) { [void][IO.Directory]::CreateDirectory($Path) }
function Write-PlainText([string]$Path,[string]$Text) {
    [IO.File]::WriteAllText($Path,$Text,[Text.UTF8Encoding]::new($false))
}
$target=Join-Path $PSScriptRoot '..\package\plugins\gta6-custom-radio'
$root=Join-Path $target 'stations'
New-Directory $root
New-Directory "$PSScriptRoot\Badges"
& "$PSScriptRoot\Badges.ps1"
$stations=@(Import-Csv -LiteralPath "$PSScriptRoot\Radios.csv" -Delimiter ';' -Encoding UTF8)
$seen=@{}
$names=@{}
if($stations.Count -gt 50){throw 'Maximum du pack : 50 directs.'}
foreach($s in $stations){
    if($s.Groupe -cnotin @('France','Monde','Solo') -or $s.Pays -cnotmatch '^[A-Z]{2}$' -or
       $s.Nom -cnotmatch "^[A-Za-z0-9][A-Za-z0-9 .&'_-]{0,32}$" -or $s.Nom.Contains('http') -or
       $s.URL -cnotmatch '^https://[a-zA-Z0-9.-]+(:[0-9]+)?/[a-zA-Z0-9_.~/?=&%:+,-]+$' -or $s.URL.Length -gt 900){
        throw "Ligne invalide dans Radios.csv : $($s.Nom)"
    }
    if($seen.ContainsKey($s.URL) -or $names.ContainsKey($s.Nom)){throw "Doublon : $($s.Nom)"}
    $seen[$s.URL]=$true
    $names[$s.Nom]=$true
}
$solo=@($stations | Where-Object Groupe -eq Solo)
if(($solo.Nom -join ';') -cne 'Skyrock;NRJ'){throw 'Garder Skyrock et NRJ en Solo, dans cet ordre.'}
foreach($group in 'France','Monde'){
    if($group -notin $stations.Groupe){throw "Groupe vide : $group"}
}
foreach($f in 'Skyrock','NRJ','France','Monde'){
    if(!(Test-Path -LiteralPath "$PSScriptRoot\Badges\$f.png" -PathType Leaf)){throw "Icone manquante : $f"}
}
$streams="# Valoria Radio - HTTPS`r`n"
$pos=0
foreach($label in 'Skyrock','NRJ','France','Monde'){
    $pos++
    $folder=Join-Path $root "0$pos-$label"
    New-Directory $folder
    Copy-Item -LiteralPath "$PSScriptRoot\Badges\$label.png" -Destination "$folder\logo.png"
    if($pos -gt 2){
        Write-PlainText "$folder\group.ini" "[station]`r`nname=$label`r`nposition=$pos`r`nworld_genre=none`r`n"
    }
}
$i=0
foreach($s in $stations){
    $i++
    $name=$s.Nom
    $position=''
    if($s.Groupe -eq 'Solo'){
        $n=[array]::IndexOf($solo.Nom,$name)+1
        $dir="$root\0$n-$name"
        $position="position=$n`r`n"
    }else{
        $groupDir=if($s.Groupe -eq 'France'){'03-France'}else{'04-Monde'}
        $dir=Join-Path "$root\$groupDir" ('{0:00}-{1}' -f $i,$s.Pays)
        New-Directory $dir
        if($s.Groupe -eq 'Monde'){$name+=" ($($s.Pays))"}
    }
    $streams+="$name=$($s.URL)`r`n"
    Write-PlainText "$dir\station.ini" "[station]`r`nname=$name`r`nsource=stream:$($s.URL)`r`nauto=1`r`n$($position)world_genre=none`r`n"
}
Write-PlainText "$target\streams.txt" $streams
