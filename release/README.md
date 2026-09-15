# Moon & Sun — developer kit

Everything needed to keep working on this app yourself and publish it to
the Play Store: full source, a built APK/AAB, the debug keystore, and a
script that installs the same Android SDK versions this was built with.

## What's here

- `source/` — the full project (web page, Capacitor Android project,
  package files) exactly as tracked in git.
- `MoonAndSun.apk` / `MoonAndSun.aab` — a release build, currently signed
  with the **debug** keystore below (see "Publishing to the Play Store"
  for why that's not what you submit).
- `moonandsun-debug.keystore` — Capacitor/Gradle's standard debug keystore
  (alias `androiddebugkey`, password `android` for both store and key).
  Fine for sideloading and quick testing; not eligible for the Play Store.
- `setup-android-sdk.sh` — installs a self-contained Android SDK
  (cmdline-tools, platform 34, build-tools 34.0.0) under `./android-sdk`.
  This is what's meant by "the SDK" here: rather than bundle several
  gigabytes of Android SDK binaries into this zip, this script fetches
  the same versions on whatever machine you run it on.

**Not included:** `moonandsun-upload.keystore`, the actual Google Play
upload key, alias `moonandsun-upload`. That was generated and sent to you
directly in an earlier message — find it and keep it somewhere durable
(a password manager, encrypted backup). **If you've lost it, say so before
generating a new one** — Play Console permanently ties an app listing to
whichever key first published it.

## One-time setup

Requires Node.js 20+ and a JDK (17 or 21).

```bash
cd source
npm install

./../setup-android-sdk.sh ../android-sdk
export ANDROID_HOME="$(pwd)/../android-sdk"
echo "sdk.dir=$ANDROID_HOME" > android/local.properties

npx cap sync android
```

## Making changes

- Edit `source/web/index.html` (the whole app — page, styles, JS — lives in
  this one file). Copy it to `source/www/index.html` too (that's the copy
  Capacitor actually packages) and run `npx cap sync android` again.
- Bump `versionCode` / `versionName` in `source/android/app/build.gradle`
  before every release you intend to publish or reinstall over a prior one
  — Android refuses to install an update with the same versionCode.

## Building

Release signing reads `android/keystore.properties`, which is gitignored
on purpose (it holds the real upload-key password) — without it, a release
build just isn't signed with the upload key.

```bash
cd source/android
cp keystore.properties.example keystore.properties   # then fill in the real password below
./gradlew assembleDebug                        # debug-signed, for sideloading
./gradlew assembleRelease bundleRelease         # release build, for Play Store
```

`keystore.properties` needs:

```
storeFile=../release/moonandsun-upload.keystore
storePassword=<the real password — you have this from when the key was generated>
keyAlias=moonandsun-upload
keyPassword=<same password>
```

Put the actual `moonandsun-upload.keystore` file at `release/` (sibling of
`source/`) — it's never included here since it's the real signing key.

Outputs land in `android/app/build/outputs/apk/release/app-release.apk`
and `android/app/build/outputs/bundle/release/app-release.aab`.

## Publishing to the Play Store

1. [Create a Google Play Developer account](https://play.google.com/console/signup)
   (one-time $25 fee) if you don't have one.
2. In Play Console, create a new app — name, default language, app/game,
   free/paid.
3. Fill in the required Store Listing fields (short/full description,
   icon, screenshots, feature graphic — you'll need to take screenshots of
   the app running), the Content Rating questionnaire, Data Safety form,
   and target audience.
4. Under **Release → Production** (or a testing track first, recommended),
   create a new release and upload `app-release.aab` built above — Play
   Console requires an AAB, not an APK, for new apps.
5. Play Console will run Play App Signing on first upload (recommended: let
   Google manage app signing when prompted, using your upload key as the
   upload certificate); submit for review.
6. Every update after that: bump `versionCode`/`versionName`, rebuild the
   AAB with the same upload keystore, upload a new release.
