# Hanna Hardware POS (Flutter) — Hanna Solutions

Hardware, sanitary, bijli, paint, cement / sariya ki dukaan ka POS: Android + Windows. Hanna Software Series ki **alag app**:
Android `com.hannasolutions.hardware`, Windows data `%APPDATA%\Hanna Solutions\Hanna Hardware POS`,
installer `HannaHardwarePOS-Setup-<version>.exe` (apna AppId). Series ki baqi apps ke saath ek hi phone / PC par chal sakti hai.
Base: Hanna Cloth POS.

## Hardware modules
- **Items & Sizes:** ek form mein item, company, shoba, unit aur saare size. Har size (paint mein har shade x dabba) alag item:
  apna barcode (`H…`), stock aur rate. Unit: feet / meter / kg / pcs …, bara pack bhi (1 coil = 90 meter, 1 length = 13 feet).
- **Teen rate:** parchoon, thok, thekedar (andar `shopkeeperPrice`). Customer par rate-type laga ho to bill khud usi rate par.
- **Company Rate Update** (Admin): ek company ke saare rate % ya Rs se, gol kar ke, pehle preview.
- **Quotation:** sale screen se save, PDF / WhatsApp, "Sale banao" par wahi rate aur aaj ki cost.
- **Thekedar ki sites:** bill par site chunein; har site ka maal / wasooli / baqaya alag, PDF statement, bill par site ka naam.
- **Mistri commission:** bill par mistri; commission bill ke total par; adaigi Expenses + Cash mein bhi, undo ke saath.
- **Stock report:** mangwane ki list (WhatsApp), shobe war maliyat, 30 din ke best sellers. **Sariya ka wazan** calculator.

Item ki maloomat `products.searchTag` mein (`hw|item|size|company|group|shade`); quotation / site / mistri `app_settings` mein
(`hw:<qism>:<id>` = JSON). Dono cloud sync aur backup mein pehle se jate hain — nayi table / migration nahi.
Code: `lib/models/hardware.dart`, `lib/models/hw_records.dart`, `lib/db/hardware_repository.dart`, `lib/db/hw_records_repository.dart`,
`lib/screens/sale_screen_hardware.dart`; test `test/hardware_test.dart`. Dukaan wale ke liye: `docs/HARDWARE_GUIDE.md`.

License (offline, device-bound, Ed25519 + 7 din trial): `docs/LICENSE_GUIDE.md`. Is app ki **apni** key hai (prefix `HHW1`),
Cloth / Mobile / Footwear wali key yahan nahi chalti. Private key `hanna_hardware_license_private.key` repo mein kabhi na daalein.

## Design — "Steel & Gold"
- Gehre steel surfaces + steel grey accent (light `#4A6072`, dark `#A9BFD1`), gold, dark mode default.
- Rang ek jagah: `lib/theme/theme_manager.dart`. Parts: `lib/widgets/hardware_premium.dart`, `lib/widgets/hw_ui.dart`, logo `hanna_hardware_logo.dart`.
- App icon (steel grey + gold ring + gold H + hathora): `app_icon/` (SVG master + PNG) aur `windows_assets/app_icon.ico`.

## Folder structure
- `lib/` — app (screens, db, sync, backup, services, models, utils, widgets, theme, license, desktop)
- `test/` — Dart tests (`flutter test`)
- `firebase/` — Firestore rules / indexes (cloud sync) + `rules-tests/`
- `tools/` — `android_fix.sh` (CI: Android native hissa, signing), `license/` (license key generator), `import_zip.sh`,
  `check_root.sh`, `make_legacy_fixtures.py`, privacy / rules deploy scripts
- `docs/` — license, setup, cloud sync, device roles, backup, expiry, app rules
- `web_public/` — privacy policy page
- `.github/workflows/` — `build.yml` (analyze + test, Android APK/AAB, iOS, Windows exe), `import-zip.yml`, `firebase-rules-test.yml`

`android/`, `ios/`, `windows/` repo mein nahi; CI `flutter create` se banata hai.

## Build (GitHub Actions)
- **Build** workflow: Actions › Build › Run workflow (aur `main` par push). Pehle Analyze + Test, phir Android / iOS / Windows.
- Flutter version `build.yml` ke `FLUTTER_VERSION` mein (abhi 3.47.x).
- Android secrets: `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_PASSWORD` (alias `ahkey`) — inhi se update hoti rehti hai.
- `pubspec.lock` repo mein hai; CI lock check karta hai.

## Windows (PC)
- Artifact: `HannaHardwarePOS-Setup-<version>.exe` (installer) aur `Hanna-Hardware-POS-windows.zip` (portable).
- VC++ runtime bundle, Windows 10/11 64-bit, admin ki zaroorat nahi, ek waqt mein ek hi app (DB mehfooz).
- Data `%APPDATA%\Hanna Solutions\Hanna Hardware POS` — uninstall / update par nahi mitta; naam **kabhi na badlein**.
- PC par: sidebar menu, text size (Ctrl + / −), shortcuts (F1). Bluetooth printer / notifications / background sync nahi.

## Code zip se update
Zip mein ek wrapper folder; repo root par `.zip` daalein to `import-zip.yml` unzip karke files add / overwrite karta hai
(`.github/` ko haath nahi lagata). Phir Build chalayein.

## Checks
`flutter analyze && flutter test`, aur `bash tools/check_root.sh`.
