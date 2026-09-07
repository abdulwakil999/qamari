# Release artifacts

`MoonAndSun-release.zip` bundles a built snapshot of the app, kept in the
repo for convenience:

- `MoonAndSun.apk` — installable release-signed APK (sideload directly).
- `MoonAndSun.aab` — Android App Bundle (the format Play Console expects).
- `moonandsun-debug.keystore` — the signing key used for both of the above.
- `index.html` — the standalone web page, same content baked into the app.
- `README.md` — this file, included for anyone who only has the zip.

## Signing

Both the APK and AAB are signed with `moonandsun-debug.keystore`:

- Alias: `androiddebugkey`
- Store password: `android`
- Key password: `android`

This is Capacitor/Gradle's standard **debug** keystore (same well-known
default credentials on every machine that runs `./gradlew` for the first
time) — not a private key generated for this project. It's fine for
sideloading and personal use, but it is **not eligible for Play Store
submission**, since Google requires a dedicated upload key. If this app is
ever published, generate a real release keystore with `keytool` and keep
its password out of version control.

## Rebuilding

The release signing config in `android/app/build.gradle` expects the
keystore unzipped at `release/moonandsun-debug.keystore`:

```bash
unzip release/MoonAndSun-release.zip moonandsun-debug.keystore -d release/

npm install
npx cap sync android
cd android
./gradlew assembleRelease bundleRelease
# outputs land in android/app/build/outputs/apk/release/ and .../bundle/release/
```
