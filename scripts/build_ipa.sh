#!/usr/bin/env bash
# Run on a Mac with Xcode installed.  Usage: ./scripts/build_ipa.sh
set -euo pipefail
cd "$(dirname "$0")/.."

NAME="ClickerTimepass"
APP="Payload/$NAME.app"
SDK="$(xcrun --sdk iphoneos --show-sdk-path)"
MIN_IOS="13.0"

echo "==> Compiling Swift (arm64)"
xcrun -sdk iphoneos swiftc \
  -target arm64-apple-ios${MIN_IOS} -sdk "$SDK" \
  -parse-as-library -O -module-name "$NAME" \
  Sources/*.swift -o "$APP/$NAME"

# Optional signing with your own profile + identity:
#   export SIGN_ID="Apple Development: Your Name (TEAMID)" TEAM_ID=ABCDE12345
#   cp ~/path/to/profile.mobileprovision "$APP/embedded.mobileprovision"
if [[ -n "${SIGN_ID:-}" ]]; then
  echo "==> Signing with $SIGN_ID"
  ENT=$(mktemp)
  cat > "$ENT" <<ENTS
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>application-identifier</key><string>${TEAM_ID:?set TEAM_ID}.com.example.clickertimepass</string>
<key>get-task-allow</key><true/>
</dict></plist>
ENTS
  codesign -f -s "$SIGN_ID" --entitlements "$ENT" "$APP"
fi

echo "==> Packing IPA"
rm -f "$NAME.ipa"
zip -qry "$NAME.ipa" Payload
echo "Done: $NAME.ipa"
