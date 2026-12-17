# Clicker Timepass (iOS .ipa project)

Your `clicker_game.html` runs inside a WKWebView wrapper.

## Layout
- `Payload/ClickerTimepass.app/` - the app bundle (this goes in the .ipa)
  - `Info.plist`, `PkgInfo`, `www/index.html`, `AppIcon*.png`, `en.lproj/`
- `Sources/` - Swift code that becomes the executable
- `scripts/build_ipa.sh` - compiles, optionally signs, zips to `ClickerTimepass.ipa`

## Build (needs a Mac + Xcode)
    ./scripts/build_ipa.sh

An unsigned IPA can be signed later with Sideloadly, AltStore, or your own Apple ID or developer account.
Change the bundle ID in `Info.plist` (`com.example.clickertimepass`) to your own.

## No Mac? Build in the cloud (free)
1. Create a new GitHub repo and upload everything in this folder (keep `.github/`).
2. Open the repo's **Actions** tab -> **Build IPA** run -> download the `ClickerTimepass-ipa` artifact.
3. Unzip it to get `ClickerTimepass.ipa`, then open it in **Sideloadly** (Windows/Mac) or **AltStore**, sign in with your Apple ID, and install.
Free Apple IDs give a 7-day install that you can re-sign.
