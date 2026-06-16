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
  String get homeExploreComponents => 'Explore the Flutter components below.';

  @override
  String get sectionButtons => 'Buttons';

  @override
  String get sectionProgress => 'Progress Indicators';

  @override
  String get progressLabel => 'Progress';

  @override
  String get progressIndeterminate => 'Indeterminate';

  @override
  String get sectionChips => 'Chips';

  @override
  String get sectionSliderSwitch => 'Slider & Switch';

  @override
  String get notificationsLabel => 'Notifications';

  @override
  String get notificationsSubtitle => 'Receive app alerts';

  @override
  String get sectionListTiles => 'List Items';

  @override
  String get sectionCards => 'Cards';

  @override
  String get statLayers => 'Layers';

  @override
  String get statFeatures => 'Features';

  @override
  String get statTests => 'Tests';

  @override
  String get snackbarMessage => 'SnackBar triggered!';

  @override
  String get dialogButton => 'Dialog';

  @override
  String get dialogTitle => 'AlertDialog';

  @override
  String get dialogContent =>
      'Example modal dialog with actions. Use AlertDialog for important confirmations and information.';

  @override
  String get dialogClose => 'Close';

  @override
  String get listTileTheme => 'Theme';

  @override
  String get listTileThemeSubtitle => 'Light / Dark mode';

  @override
  String get listTileLanguage => 'Language';

  @override
  String get listTileLanguageSubtitle => 'PT-BR / EN';

  @override
  String get listTileSecurity => 'Security';

  @override
  String get listTileSecuritySubtitle => 'Secure Storage';

  @override
  String get listTileApi => 'API';

  @override
  String get listTileApiSubtitle => 'Clean Architecture';

  @override
  String get archStack => 'Clean Architecture + BLoC + DDD';

  @override
  String get archStructure => 'Feature-based structure';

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
  String get weatherTitle => 'Weather';

  @override
  String get weatherCity => 'São Paulo, BR';

  @override
  String get weatherLoading => 'Loading weather...';

  @override
  String get weatherError => 'Could not load weather';

  @override
  String get weatherRetry => 'Try again';

  @override
  String get weatherHumidity => 'Humidity';

  @override
  String get weatherWindSpeed => 'Wind';

  @override
  String get weatherFeelsLike => 'Feels like';

  @override
  String weatherLastUpdated(String time) {
    return 'Updated at $time';
  }

  @override
  String get weatherClearSky => 'Clear sky';

  @override
  String get weatherMainlyClear => 'Mainly clear';

  @override
  String get weatherPartlyCloudy => 'Partly cloudy';

  @override
  String get weatherOvercast => 'Overcast';

  @override
  String get weatherFog => 'Fog';

  @override
  String get weatherDrizzle => 'Drizzle';

  @override
  String get weatherRain => 'Rain';

  @override
  String get weatherSnow => 'Snow';

  @override
  String get weatherRainShowers => 'Rain showers';

  @override
  String get weatherThunderstorm => 'Thunderstorm';

  @override
  String get weatherUnknown => 'Unknown weather';

  @override
  String get errorInvalidCredentials => 'Invalid credentials';

  @override
  String get errorNetwork => 'No internet connection';

  @override
  String get errorServer => 'Server error, please try again';

  @override
  String get errorUnknown => 'Unexpected error';
}
