# ASecurityGuru App

Flutter app with 4 tabs: Basics, News, CVE Tracker, Glossary. Built to match
the wireframe design — navy/amber theme, same card layout and severity
badges.

## Before you do anything: edit the URLs

Open `lib/services/api_service.dart` and confirm these three URLs match your
live site exactly:

```dart
static const String wpPostsUrl = 'https://asecurityguru.com/wp-json/wp/v2/posts';
static const String newsFeedUrl = 'https://asecurityguru.com/tools/news-feed.php';
static const String cveFeedUrl = 'https://asecurityguru.com/tools/cve-feed.php';
```

The two PHP files (`news-feed.php`, `cve-feed.php`) need to already be live
on your server for News and CVE Tracker to load data.

## How to get an installable APK (no local install needed)

1. Create a free GitHub account if you don't have one, and create a new
   repository (public or private — both work).
2. Upload this entire folder's contents using "Add file → Upload files" on
   the repo page. Drag the whole folder in so the structure stays intact —
   you should end up with `lib/`, `.github/workflows/build-apk.yml`,
   `pubspec.yaml`, etc. at the right paths.
3. Go to the **Actions** tab of your repo. A build should start
   automatically (takes 5–10 minutes the first time).
4. When the run finishes (green check), click into it, scroll down to
   **Artifacts**, and download `asg-app-release-apk`. It's a zip containing
   the APK.
5. Unzip it, get the `.apk` file onto your Android phone (email it to
   yourself, or upload to Google Drive and download on the phone), then tap
   it to install. Android will ask you to allow "install from unknown
   sources" once — that's normal for any app installed outside the Play
   Store.

If the build fails, open the failed step in the Actions log and paste the
error back — first-time Flutter CI setups often need one small fix (a
package version mismatch, etc.).

## What's intentionally left for later

- **App icon / splash screen** — currently the Flutter default. Swap in
  your ASG shield logo using the `flutter_launcher_icons` package once the
  basic build works.
- **Glossary tab** — static placeholder terms for now. Wire it to a real
  WordPress endpoint the same way Basics works once you've decided on a
  content structure for it.
- **Play Store signing** — this APK is fine for sideloading/testing, but
  the Play Store requires a signed app bundle (`.aab`) with your own
  upload key. That's a separate, later step.
- **AdMob / monetization** — not wired in yet; add once the app is stable
  and you're ready to decide on ad placement.
