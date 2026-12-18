# Hanna Hardware POS — app icon

Hanna Software Series ka Hardware icon: steel grey radial background (`#7C8A97` se `#151B21`), patli gold ring, gold "H" ke sutoon,
beech mein hathora (lohe ka sar, lakri ka dasta). Android adaptive foreground mein ring + H 74% par.

- `hanna_hardware_icon.svg` — poora icon (master). `hanna_hardware_foreground.svg` — bina background (Android adaptive).
- `android/` — CI (`build.yml` › Set Android app icon) `android/app/src/main/res/` mein copy karta hai; adaptive background `#3F4B56`.
- `ios/icon_<px>.png` — CI AppIcon.appiconset ki har PNG ko usi size se badalta hai (alpha nahi, background `#3F4B56`).
- Windows: `../windows_assets/app_icon.ico` (16–256 px).
- App ke andar (About / License / Settings) wahi logo `lib/widgets/hanna_hardware_logo.dart` mein CustomPaint se.

Icon badalna ho to SVG badal kar ye PNG/ICO dobara banayein (rsvg-convert + ImageMagick).
