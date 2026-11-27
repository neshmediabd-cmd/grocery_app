# Fresh Basket – Flutter grocery app (Android + iOS)

## Run it
1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Create a fresh project, then copy this code into it:
   flutter create grocery_app
   cd grocery_app
   (replace the `lib/` folder and `pubspec.yaml` with the ones from this folder)
3. flutter pub get
4. flutter run

## Build for the stores
- Android (Play Store):  flutter build appbundle
- iOS (App Store):       flutter build ipa   (needs a Mac with Xcode)

## What works now
Home with search + categories, product details, cart with quantity
controls, delivery slot, payment choice, order summary.
Data is sample data in lib/data/sample_products.dart.

## Next
Backend API, phone OTP login, real orders, bKash/Nagad payment,
push notifications, admin panel.

## Get an installable APK without installing Flutter
1. Create a free GitHub account and a new repository.
2. Upload everything in this folder (including the hidden .github folder).
3. Open the repo > Actions > "Build Android APK" > Run workflow.
4. When it finishes (about 5-8 minutes), download "fresh-basket-apk" from the run page.
5. Unzip it and copy app-release.apk to your phone, then install it.
