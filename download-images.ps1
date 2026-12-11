# 메주고리예 사이트 사진 16장 내려받기 (Windows PowerShell)
# 사용법: index-offline.html 과 같은 폴더에서 이 파일을 마우스 오른쪽 → "PowerShell에서 실행"

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path "$PSScriptRoot\images" | Out-Null
$photos = [ordered]@{
  "hero-home.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/1/11/Saint_James_Church_%28St._Jakov%29_Medjugorje_-_Hotel_Pansion_Porta_-_Bosnia_Herzegovina_-_Creative_Commons_by_gnuckx_%284694621821%29.jpg/1920px-Saint_James_Church_%28St._Jakov%29_Medjugorje_-_Hotel_Pansion_Porta_-_Bosnia_Herzegovina_-_Creative_Commons_by_gnuckx_%284694621821%29.jpg"
  "hero-intro.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/a/ae/Statue_of_Virgin_Mary_in_Medjugorje_-_Bosnia_Herzegovina_07.jpg/1920px-Statue_of_Virgin_Mary_in_Medjugorje_-_Bosnia_Herzegovina_07.jpg"
  "village.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/a/ae/Medjugorje1-08.JPG/1280px-Medjugorje1-08.JPG"
  "apparition-hill.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e7/Medgorje-188_Felici-Marija_Podbrdo.jpg/960px-Medgorje-188_Felici-Marija_Podbrdo.jpg"
  "cross-mountain.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/e/ec/Medjugorje_cross.jpg/960px-Medjugorje_cross.jpg"
  "st-james-church.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a2/St._Jacob%27s_Church%2C_Medjugorje%2C_Herzegovina.JPG/1280px-St._Jacob%27s_Church%2C_Medjugorje%2C_Herzegovina.JPG"
  "hero-messages.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/e/ed/Medjugorje_%285778626796%29.jpg/1920px-Medjugorje_%285778626796%29.jpg"
  "era-early.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f4/Medjugorje.Salita_al_Podbrdo..JPG/1280px-Medjugorje.Salita_al_Podbrdo..JPG"
  "era-90s.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/5/5b/Krizevac_Medjugorje_-_Hotel_Pansion_Porta_-_Bosnia_Herzegovina_-_Creative_Commons_by_gnuckx_%284695201268%29.jpg/1280px-Krizevac_Medjugorje_-_Hotel_Pansion_Porta_-_Bosnia_Herzegovina_-_Creative_Commons_by_gnuckx_%284695201268%29.jpg"
  "era-2000s.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/3/3a/Festiwal_w_Medjugorje.jpg/1280px-Festiwal_w_Medjugorje.jpg"
  "era-today.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/3/30/Medjugorje_143.JPG/1280px-Medjugorje_143.JPG"
  "topic-peace.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/1/1d/Pigeon_in_flight_dtab.jpg/500px-Pigeon_in_flight_dtab.jpg"
  "topic-faith.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/9/9d/Krizevac_Medjugorje_-_Hotel_Pansion_Porta_-_Bosnia_Herzegovina_-_Creative_Commons_by_gnuckx_%284694572853%29.jpg/500px-Krizevac_Medjugorje_-_Hotel_Pansion_Porta_-_Bosnia_Herzegovina_-_Creative_Commons_by_gnuckx_%284694572853%29.jpg"
  "topic-conversion.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/1/1c/Igreja_de_S%C3%A3o_Francisco_Salvador_Confessional_2019-7139.jpg/500px-Igreja_de_S%C3%A3o_Francisco_Salvador_Confessional_2019-7139.jpg"
  "topic-prayer.jpg" = "https://upload.wikimedia.org/wikipedia/commons/2/28/Candles_in_Medjugorje.jpg"
  "topic-fasting.jpg" = "https://thumb.wikimedia.org/wikipedia/commons/thumb/6/64/Bread_in_the_Hellenic_Republic.jpg/500px-Bread_in_the_Hellenic_Republic.jpg"
}
foreach ($name in $photos.Keys) {
  $out = Join-Path "$PSScriptRoot\images" $name
  Write-Host "내려받는 중: $name"
  Invoke-WebRequest -Uri $photos[$name] -OutFile $out -UserAgent "MedjugorjeClassSite/1.0"
}
Write-Host ""
Write-Host "완료! images 폴더에 사진 16장이 저장되었습니다." -ForegroundColor Green
Read-Host "엔터를 누르면 창이 닫힙니다"
