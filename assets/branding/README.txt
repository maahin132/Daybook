DAYBOOK Android Adaptive Icon Assets

Files:
- daybook_bg.png: solid Midnight Blue adaptive background (1024x1024)
- daybook_fg.png: transparent notebook foreground, centered with safe margins (1024x1024)

Copy both PNG files into:
assets/branding/

Use this flutter_launcher_icons configuration at the top level of pubspec.yaml
(not nested inside the flutter: section):

flutter_launcher_icons:
  android: true
  ios: false
  adaptive_icon_background: "assets/branding/daybook_bg.png"
  adaptive_icon_foreground: "assets/branding/daybook_fg.png"
  min_sdk_android: 21

Then run from the project root:
flutter pub get
dart run flutter_launcher_icons
flutter run

Keep the existing flutter: assets section unchanged if you still use daybook_logo.png.
