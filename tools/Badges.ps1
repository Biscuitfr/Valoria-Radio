# Original Valoria wheel graphics. Rebuild with Windows PowerShell.
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing
function New-RadioBadge($name,$color,$title,$bottom){
    $bmp = [Drawing.Bitmap]::new(256,256)
    $g = [Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode='AntiAlias'
    $g.Clear([Drawing.ColorTranslator]::FromHtml('#101121'))
    $accent = [Drawing.SolidBrush]::new([Drawing.ColorTranslator]::FromHtml($color))
    $ring = [Drawing.Pen]::new($accent,7)
    $g.DrawEllipse($ring,12,12,232,232)
    $g.TranslateTransform(128,128)
    $g.RotateTransform(-8)
    $heights = 8,22,16,36,49,26,38,18,8
    for($i=0;$i -lt 9;$i++){
        $h=$heights[$i]
        $g.FillRectangle($accent,[int](($i-4)*12-4),[int](-64-$h/2),8,$h)
    }
    function Write-BadgeLine($str,$width,$height,$y,$ink) {
        $path = [Drawing.Drawing2D.GraphicsPath]::new()
        $path.AddString($str,[Drawing.FontFamily]::new('Arial Black'),0,100,[Drawing.Point]::Empty,[Drawing.StringFormat]::GenericTypographic)
        $bounds=$path.GetBounds()
        $mx = [Drawing.Drawing2D.Matrix]::new()
        $mx.Translate([single](-$width/2),[single]($y-$height/2))
        $mx.Scale([single]($width/$bounds.Width),[single]($height/$bounds.Height))
        $mx.Translate(-$bounds.X,-$bounds.Y)
        $path.Transform($mx)
        $g.FillPath($ink,$path)
        $mx.Dispose()
        $path.Dispose()
    }
    Write-BadgeLine $title 202 62 0 ([Drawing.Brushes]::White)
    Write-BadgeLine $bottom 125 29 60 $accent
    $bmp.Save((Join-Path $PSScriptRoot "Badges\$name.png"),[Drawing.Imaging.ImageFormat]::Png)
    $ring.Dispose()
    $accent.Dispose()
    $g.Dispose()
    $bmp.Dispose()
}
New-RadioBadge Skyrock '#42CCFF' SKY ROCK
New-RadioBadge NRJ '#FF4563' NRJ LIVE
New-RadioBadge France '#2EEAD1' FRANCE RADIO
New-RadioBadge Monde '#FFB545' MONDE RADIO
