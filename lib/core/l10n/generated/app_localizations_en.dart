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
  String get profileTitle => 'Profile';

  @override
  String get themeLabel => 'Dark theme';

  @override
  String get errorInvalidCredentials => 'Invalid credentials';

  @override
  String get errorNetwork => 'No internet connection';

  @override
  String get errorServer => 'Server error, please try again';

  @override
  String get errorUnknown => 'Unexpected error';
}
