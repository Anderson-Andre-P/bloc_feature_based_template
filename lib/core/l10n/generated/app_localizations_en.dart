// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Template';

  @override
  String get loginTitle => 'Sign In';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailHint => 'your@email.com';

  @override
  String get passwordLabel => 'Password';

  @override
  String get loginButton => 'Sign In';

  @override
  String get logoutButton => 'Sign Out';

  @override
  String get homeTitle => 'Home';

  @override
  String homeWelcome(String name) {
    return 'Welcome, $name!';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get accountSection => 'Account';

  @override
  String get preferencesSection => 'Preferences';

  @override
  String get appInfoSection => 'About';

  @override
  String get themeLabel => 'Dark theme';

  @override
  String get languageLabel => 'Language';

  @override
  String get languagePtBr => 'Português (BR)';

  @override
  String get languageEn => 'English';

  @override
  String get appVersion => 'Version 0.1.0';

  @override
  String get appDescription =>
      'Clean Architecture template with BLoC, DDD and Feature-based structure.';

  @override
  String get errorInvalidCredentials => 'Invalid credentials';

  @override
  String get errorNetwork => 'No internet connection';

  @override
  String get errorServer => 'Server error, please try again';

  @override
  String get errorUnknown => 'Unexpected error';
}
