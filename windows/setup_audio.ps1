# setup_audio.ps1
# بيرتب ملفات الصوت من فولدر astro_sound (بعد ما تنزليه من الدرايف وتفكيه)
# جوه assets\audio في مشروع اللعبة، ولو ffmpeg موجود بيحوّل المزيكا الكبيرة لـ mp3.
#
# الاستخدام (من PowerShell جوه فولدر المشروع):
#   .\setup_audio.ps1 -Source "C:\Users\You\Downloads\astro_sound"
#
param(
  [Parameter(Mandatory = $true)][string]$Source,
  [string]$Project = "."
)

$sfx   = Join-Path $Project "assets\audio\sfx"
$music = Join-Path $Project "assets\audio\music"
$amb   = Join-Path $Project "assets\audio\ambience"
New-Item -ItemType Directory -Force -Path $sfx, $music, $amb | Out-Null

# ملفات المزيكا (بتتحول لـ mp3 لأنها كبيرة: ممكن توصل 20 ميجا)
$musicNames = @("start_menu", "music_conjunction", "win 1", "Victory!",
                "lose music 3 - 1_0", "game over 8-bit")
# الأجواء
$ambNames = @("wind1")
# مقاطع طويلة بتتقص: اسم الملف = أقصى مدة بالثواني
$trim = @{ "lose music 3 - 1_0" = 6; "game over 8-bit" = 6; "Victory!" = 9; "win 1" = 6 }

$hasFfmpeg = $null -ne (Get-Command ffmpeg -ErrorAction SilentlyContinue)
if (-not $hasFfmpeg) {
  Write-Host "ffmpeg مش موجود: هنسخ الملفات زي ما هي (الحجم هيبقى كبير). نزّلي ffmpeg لو عايزة تصغري اللعبة." -ForegroundColor Yellow
}

$files = Get-ChildItem -Path $Source -Recurse -File |
         Where-Object { $_.Extension -in ".wav", ".mp3", ".ogg" }

foreach ($f in $files) {
  $name = $f.BaseName
  if ($musicNames -contains $name) { $target = $music }
  elseif ($ambNames -contains $name) { $target = $amb }
  else { $target = $sfx }

  $isBig = ($target -ne $sfx)
  if ($isBig -and $hasFfmpeg -and $f.Extension -eq ".wav") {
    $out = Join-Path $target ($name + ".mp3")
    $ffArgs = @("-y", "-loglevel", "error", "-i", $f.FullName)
    if ($trim.ContainsKey($name)) {
      $secs = [int]$trim[$name]
      $st = $secs - 2
      $ffArgs += @("-t", "$secs", "-af", "afade=t=out:st=${st}:d=2")
    }
    $ffArgs += @("-ac", "2", "-b:a", "128k", $out)
    & ffmpeg @ffArgs
    Write-Host "mp3  : $name"
  }
  else {
    Copy-Item -LiteralPath $f.FullName -Destination $target -Force
    Write-Host "copy : $($f.Name) -> $(Split-Path $target -Leaf)"
  }
}

Write-Host ""
Write-Host "خلصت. شغلي: flutter pub get ثم flutter run" -ForegroundColor Green
