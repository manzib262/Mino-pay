# Mini Pay

Android app that quickly dials **MTN Rwanda Mobile Money** USSD codes.
No internet, backend, Firebase, login, database or ads. Only dependency: `url_launcher`.

## Features
- Splash screen, Material 3 green light theme, custom app icon
- **Send Money** → `*182*1*1*PHONE*AMOUNT#`
  (phone: 10 digits, starts with `07`; amount > 0)
- **Pay Merchant** → `*182*8*1*MERCHANT*AMOUNT#`
  (merchant code not empty; amount > 0)
- `#` is encoded as `%23` and the phone dialer opens pre-filled
- SnackBar validation errors and a loading animation while opening the dialer

## Run
```bash
cd mini_pay
flutter create . --platforms=android   # one-time: adds gradle wrapper jar/scripts; keeps existing files
flutter pub get
flutter run
```
Requires Flutter 3.22+ (Dart 3.3+). Build a release APK with `flutter build apk --release`.

## Structure
```
lib/
  main.dart                  App entry + theme
  screens/                   splash, home, send_money, merchant
  services/ussd_service.dart USSD builder + dialer launcher
  widgets/                   custom_button, custom_textfield
assets/logo.png
```

## Note
Android cannot auto-confirm USSD without special permissions, so the dialer opens
with the code filled in and the user taps the call button.
