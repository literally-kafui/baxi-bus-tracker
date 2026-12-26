param(
  [string]$ImagePath = "design/baxi-design.png",
  [string]$OutputPath = "design/design-measurements.json"
)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing
$resolved = (Resolve-Path $ImagePath).Path
$bitmap = [System.Drawing.Bitmap]::FromFile($resolved)
try {
  $regions = @(
    @{ name = "appBackground"; x = 18; y = 112; width = 350; height = 62 },
    @{ name = "darkCard"; x = 24; y = 472; width = 344; height = 185 },
    @{ name = "limeButton"; x = 40; y = 606; width = 310; height = 34 },
    @{ name = "mutedSurface"; x = 24; y = 675; width = 340; height = 52 },
    @{ name = "whiteSurface"; x = 460; y = 540; width = 360; height = 68 },
    @{ name = "userLocationDot"; x = 236; y = 407; width = 10; height = 12 },
    @{ name = "mapPark"; x = 205; y = 194; width = 55; height = 60 }
  )
  $regionResults = foreach ($region in $regions) {
    $counts = @{}
    for ($y = $region.y; $y -lt ($region.y + $region.height); $y += 2) {
      for ($x = $region.x; $x -lt ($region.x + $region.width); $x += 2) {
        $pixel = $bitmap.GetPixel($x, $y)
        $r = [int]([Math]::Round($pixel.R / 8.0) * 8); if ($r -gt 255) { $r = 255 }
        $g = [int]([Math]::Round($pixel.G / 8.0) * 8); if ($g -gt 255) { $g = 255 }
        $b = [int]([Math]::Round($pixel.B / 8.0) * 8); if ($b -gt 255) { $b = 255 }
        $key = "#{0:X2}{1:X2}{2:X2}" -f $r, $g, $b
        if ($counts.ContainsKey($key)) { $counts[$key]++ } else { $counts[$key] = 1 }
      }
    }
    $dominant = $counts.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 1
    [ordered]@{ name = $region.name; boundsPx = @($region.x, $region.y, $region.width, $region.height); dominantSampledHex = $dominant.Name; sampledPixels = ($region.width * $region.height / 4) }
  }
  $darkText = @{ x = 18; y = 120; width = 355; height = 42 }
  $textMinX = $bitmap.Width; $textMinY = $bitmap.Height; $textMaxX = -1; $textMaxY = -1
  for ($y = $darkText.y; $y -lt ($darkText.y + $darkText.height); $y++) {
    for ($x = $darkText.x; $x -lt ($darkText.x + $darkText.width); $x++) {
      $pixel = $bitmap.GetPixel($x, $y)
      if ($pixel.R -lt 90 -and $pixel.G -lt 110 -and $pixel.B -lt 100) {
        if ($x -lt $textMinX) { $textMinX = $x }; if ($x -gt $textMaxX) { $textMaxX = $x }
        if ($y -lt $textMinY) { $textMinY = $y }; if ($y -gt $textMaxY) { $textMaxY = $y }
      }
    }
  }
  $accent = @{ x = 28; y = 596; width = 338; height = 58 }
  $secondaryCounts = @{}
  for ($y = 156; $y -lt 174; $y += 1) {
    for ($x = 20; $x -lt 260; $x += 1) {
      $pixel = $bitmap.GetPixel($x, $y)
      if ($pixel.R -ge 70 -and $pixel.R -le 185 -and $pixel.G -ge 70 -and $pixel.G -le 185 -and $pixel.B -ge 70 -and $pixel.B -le 185) {
        $r = [int]([Math]::Round($pixel.R / 8.0) * 8); if ($r -gt 255) { $r = 255 }
        $g = [int]([Math]::Round($pixel.G / 8.0) * 8); if ($g -gt 255) { $g = 255 }
        $b = [int]([Math]::Round($pixel.B / 8.0) * 8); if ($b -gt 255) { $b = 255 }
        $key = "#{0:X2}{1:X2}{2:X2}" -f $r, $g, $b
        if ($secondaryCounts.ContainsKey($key)) { $secondaryCounts[$key]++ } else { $secondaryCounts[$key] = 1 }
      }
    }
  }
  $secondaryDominant = $secondaryCounts.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 1
  $accentRows = @{}
  for ($y = $accent.y; $y -lt ($accent.y + $accent.height); $y++) {
    $xs = [System.Collections.Generic.List[int]]::new()
    for ($x = $accent.x; $x -lt ($accent.x + $accent.width); $x++) {
      $pixel = $bitmap.GetPixel($x, $y)
      if ($pixel.R -gt 170 -and $pixel.G -gt 205 -and $pixel.B -lt 190) { $xs.Add($x) }
    }
    if ($xs.Count -gt 40) { $accentRows[$y] = @{ minX = ($xs | Measure-Object -Minimum).Minimum; maxX = ($xs | Measure-Object -Maximum).Maximum; count = $xs.Count } }
  }
  $accentY = @($accentRows.Keys | ForEach-Object { [int]$_ } | Sort-Object)
  $accentMaxWidth = ($accentRows.Values | ForEach-Object { $_.count } | Measure-Object -Maximum).Maximum
  $accentTopWidth = if ($accentY.Count) { $accentRows[$accentY[0]].count } else { 0 }
  $accentMinX = if ($accentY.Count) { ($accentRows.Values | ForEach-Object { $_.minX } | Measure-Object -Minimum).Minimum } else { 0 }
  $accentMaxX = if ($accentY.Count) { ($accentRows.Values | ForEach-Object { $_.maxX } | Measure-Object -Maximum).Maximum } else { 0 }
  $result = [ordered]@{
    source = $ImagePath
    image = [ordered]@{ widthPx = $bitmap.Width; heightPx = $bitmap.Height; format = "PNG" }
    method = "2 px grid per named flat region, quantized to 8 RGB steps; dominant bucket reported. Geometry includes dark-ink and accent-mask bounds in source pixels. Source artwork originated as JPEG, so colors retain compression variance."
    regions = @($regionResults)
    textSecondarySample = [ordered]@{ probePx = @(20, 156, 240, 18); acceptedRgbRange = @(70, 185); dominantSampledHex = $secondaryDominant.Name; sampledPixels = $secondaryDominant.Value }
    geometry = [ordered]@{
      darkHeadingInkBoundsPx = if ($textMaxX -ge 0) { @($textMinX, $textMinY, ($textMaxX - $textMinX + 1), ($textMaxY - $textMinY + 1)) } else { @() }
      darkHeadingInkHeightPx = if ($textMaxY -ge 0) { $textMaxY - $textMinY + 1 } else { 0 }
      darkHeadingInkProbePx = @($darkText.x, $darkText.y, $darkText.width, $darkText.height)
      homeLimeButtonBoundsPx = if ($accentY.Count) { @($accentMinX, $accentY[0], ($accentMaxX - $accentMinX + 1), ($accentY[-1] - $accentY[0] + 1)) } else { @() }
      homeLimeButtonTopRowInsetPx = if ($accentY.Count) { $accentRows[$accentY[0]].minX - $accentMinX } else { 0 }
      homeLimeButtonRowsWithAtLeast41AccentPixels = $accentY.Count
      homeLimeButtonMaxAccentPixelsPerRow = $accentMaxWidth
      homeLimeButtonTopRowAccentPixels = $accentTopWidth
      geometryNote = "Color-mask bounds are raster evidence. Rounded-corner radius and typographic em size cannot be recovered exactly from an anti-aliased JPEG; report ink bounds and pixel spans, not a claimed font size or radius."
    }
  }
  $result | ConvertTo-Json -Depth 6 | Set-Content -Encoding utf8 $OutputPath
  $result | ConvertTo-Json -Depth 6
}
finally { $bitmap.Dispose() }
