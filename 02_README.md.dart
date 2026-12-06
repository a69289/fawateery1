# فواتيري (Fawateery)

Flutter app (Dart, Material 3, Arabic RTL) built from the 12-screen design board, plus extra screens.

## Run
1. Install Flutter (stable): https://docs.flutter.dev/get-started/install
2. In this folder: `flutter pub get`
3. `flutter run` (phone/emulator) or `flutter run -d chrome`

If `flutter run` complains about missing platform folders: `flutter create .` (keeps lib/ as is).

## Structure
- lib/theme.dart: colors sampled from the design, theme
- lib/models.dart: models and sample data
- lib/screens/: one file per screen
- lib/widgets/: shared widgets

## Screens
Splash, onboarding, login/sign up, home, add invoice, invoices list, invoice details, calendar, reports, subscriptions, notifications, settings. Extra: search, add subscription, edit profile, language and currency, about, "more" tab.
