# Telecharge les photos (Wikimedia Commons) dans img\web pour que le site marche meme hors ligne.
# Lancer dans PowerShell depuis le dossier du site :  powershell -ExecutionPolicy Bypass -File .\telecharger-photos.ps1
$dir = Join-Path $PSScriptRoot 'img\web'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$photos = [ordered]@{
 'enfance-1882.jpg'   = 'Albert_Einstein_at_the_age_of_three_(1882).jpg'
 'diplome-1900.jpg'   = 'Einstein_Lehrerdiplom_Bauzeitung.jpg'
 'brevets-1904.jpg'   = 'Einstein_patentoffice.jpg'
 'olympia-1903.jpg'   = 'Einstein-with-habicht-and-solovine.jpg'
 'einstein-1905.jpg'  = 'Albert_Einstein_ETH-Bib_Portr_05937.jpg'
 'rg-1916.jpg'        = ('Einstein_Die_Grundlage_der_allgemeinen_Relativit' + [char]0xE4 + 'tstheorie_Sonderdruck_1916_Titel.jpg')
 'leiden-1916.jpg'    = '08608_einstein_1916.jpg'
 'nobel-1921.png'     = 'Albert_Einstein_(Nobel).png'
 'princeton-1933.jpg' = 'Einstein_1933.jpg'
 'einstein-1947.jpg'  = 'Albert_Einstein_Head.jpg'
 'eclipse-1919.jpg'   = '1919_eclipse_positive.jpg'
 'perrin.png'         = 'PerrinPlot2.svg'
 'einstein-cross.jpg' = 'Einstein_cross.jpg'
 'm87.jpg'            = 'Black_hole_-_Messier_87_crop_max_res.jpg'
 'ligo.jpg'           = 'LIGO_Hanford_aerial_05.jpg'
 'gps.jpg'            = 'GPS_Satellite_NASA_art-iif.jpg'
 'newton.jpg'         = 'GodfreyKneller-IsaacNewton-1689.jpg'
 'bachelard.jpg'      = 'Gaston_Bachelard.jpg'
 'popper.jpg'         = 'Karl_Popper.jpg'
 'bernard.jpg'        = 'Claude_Bernard.jpg'
}
$ok = 0
foreach ($k in $photos.Keys) {
  $u = 'https://commons.wikimedia.org/wiki/Special:FilePath/' + [uri]::EscapeDataString($photos[$k]) + '?width=960'
  try {
    Invoke-WebRequest -Uri $u -OutFile (Join-Path $dir $k) -UseBasicParsing -UserAgent 'EinsteinSchoolPresentation/1.0 (projet scolaire)'
    Write-Host "OK      $k" -ForegroundColor Green; $ok++
  } catch { Write-Host "ERREUR  $k  ($($_.Exception.Message))" -ForegroundColor Red }
  Start-Sleep -Milliseconds 400
}
Write-Host "`n$ok / $($photos.Count) photos telechargees dans img\web"
