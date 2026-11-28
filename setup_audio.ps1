param(
  [Parameter(Mandatory = $true)][string]$Source,
  [string]$Project = "."
)

$sfx   = Join-Path $Project "assets\audio\sfx"
$music = Join-Path $Project "assets\audio\music"
$amb   = Join-Path $Project "assets\audio\ambience"
New-Item -ItemType Directory -Force -Path $sfx, $music, $amb | Out-Null

$musicNames = @("start_menu", "music_conjunction", "win 1", "Victory!", "lose music 3 - 1_0", "game over 8-bit")
$ambNames = @("wind1")

$files = Get-ChildItem -Path $Source -Recurse -File | Where-Object { $_.Extension -in ".wav", ".mp3", ".ogg" }

foreach ($f in $files) {
  $name = $f.BaseName
  if ($musicNames -contains $name) { $target = $music }
  elseif ($ambNames -contains $name) { $target = $amb }
  else { $target = $sfx }

  Copy-Item -LiteralPath $f.FullName -Destination $target -Force
  Write-Host "Copy: $($f.Name) -> $(Split-Path $target -Leaf)"
}

Write-Host "`nDone! Now run: flutter pub get then flutter run" -ForegroundColor Green