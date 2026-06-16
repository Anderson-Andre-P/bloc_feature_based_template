import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt'),
  ];

  /// No description provided for @appName.
  ///
  /// In pt, this message translates to:
  /// **'Template'**
  String get appName;

  /// No description provided for @loginTitle.
  ///
  /// In pt, this message translates to:
  /// **'Entrar'**
  String get loginTitle;

  /// No description provided for @emailLabel.
  ///
  /// In pt, this message translates to:
  /// **'E-mail'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In pt, this message translates to:
  /// **'seu@email.com'**
  String get emailHint;

  /// No description provided for @passwordLabel.
  ///
  /// In pt, this message translates to:
  /// **'Senha'**
  String get passwordLabel;

  /// No description provided for @loginButton.
  ///
  /// In pt, this message translates to:
  /// **'Entrar'**
  String get loginButton;

  /// No description provided for @logoutButton.
  ///
  /// In pt, this message translates to:
  /// **'Sair'**
  String get logoutButton;

  /// No description provided for @homeTitle.
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get homeTitle;

  /// No description provided for @homeWelcome.
  ///
  /// In pt, this message translates to:
  /// **'Bem-vindo, {name}!'**
  String homeWelcome(String name);

  /// No description provided for @homeExploreComponents.
  ///
  /// In pt, this message translates to:
  /// **'Explore os componentes Flutter abaixo.'**
  String get homeExploreComponents;

  /// No description provided for @sectionButtons.
  ///
  /// In pt, this message translates to:
  /// **'Botões'**
  String get sectionButtons;

  /// No description provided for @sectionProgress.
  ///
  /// In pt, this message translates to:
  /// **'Indicadores de Progresso'**
  String get sectionProgress;

  /// No description provided for @progressLabel.
  ///
  /// In pt, this message translates to:
  /// **'Progresso'**
  String get progressLabel;

  /// No description provided for @progressIndeterminate.
  ///
  /// In pt, this message translates to:
  /// **'Indeterminado'**
  String get progressIndeterminate;

  /// No description provided for @sectionChips.
  ///
  /// In pt, this message translates to:
  /// **'Chips'**
  String get sectionChips;

  /// No description provided for @sectionSliderSwitch.
  ///
  /// In pt, this message translates to:
  /// **'Slider & Switch'**
  String get sectionSliderSwitch;

  /// No description provided for @notificationsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Notificações'**
  String get notificationsLabel;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Receber alertas do app'**
  String get notificationsSubtitle;

  /// No description provided for @sectionListTiles.
  ///
  /// In pt, this message translates to:
  /// **'Itens de Lista'**
  String get sectionListTiles;

  /// No description provided for @sectionCards.
  ///
  /// In pt, this message translates to:
  /// **'Cards'**
  String get sectionCards;

  /// No description provided for @statLayers.
  ///
  /// In pt, this message translates to:
  /// **'Camadas'**
  String get statLayers;

  /// No description provided for @statFeatures.
  ///
  /// In pt, this message translates to:
  /// **'Features'**
  String get statFeatures;

  /// No description provided for @statTests.
  ///
  /// In pt, this message translates to:
  /// **'Testes'**
  String get statTests;

  /// No description provided for @snackbarMessage.
  ///
  /// In pt, this message translates to:
  /// **'SnackBar disparado!'**
  String get snackbarMessage;

  /// No description provided for @dialogButton.
  ///
  /// In pt, this message translates to:
  /// **'Diálogo'**
  String get dialogButton;

  /// No description provided for @dialogTitle.
  ///
  /// In pt, this message translates to:
  /// **'AlertDialog'**
  String get dialogTitle;

  /// No description provided for @dialogContent.
  ///
  /// In pt, this message translates to:
  /// **'Exemplo de diálogo modal com ações. Use AlertDialog para confirmações e informações importantes.'**
  String get dialogContent;

  /// No description provided for @dialogClose.
  ///
  /// In pt, this message translates to:
  /// **'Fechar'**
  String get dialogClose;

  /// No description provided for @listTileTheme.
  ///
  /// In pt, this message translates to:
  /// **'Tema'**
  String get listTileTheme;

  /// No description provided for @listTileThemeSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Light / Dark mode'**
  String get listTileThemeSubtitle;

  /// No description provided for @listTileLanguage.
  ///
  /// In pt, this message translates to:
  /// **'Idioma'**
  String get listTileLanguage;

  /// No description provided for @listTileLanguageSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'PT-BR / EN'**
  String get listTileLanguageSubtitle;

  /// No description provided for @listTileSecurity.
  ///
  /// In pt, this message translates to:
  /// **'Segurança'**
  String get listTileSecurity;

  /// No description provided for @listTileSecuritySubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Secure Storage'**
  String get listTileSecuritySubtitle;

  /// No description provided for @listTileApi.
  ///
  /// In pt, this message translates to:
  /// **'API'**
  String get listTileApi;

  /// No description provided for @listTileApiSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Clean Architecture'**
  String get listTileApiSubtitle;

  /// No description provided for @archStack.
  ///
  /// In pt, this message translates to:
  /// **'Clean Architecture + BLoC + DDD'**
  String get archStack;

  /// No description provided for @archStructure.
  ///
  /// In pt, this message translates to:
  /// **'Feature-based structure'**
  String get archStructure;

  /// No description provided for @settingsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Configurações'**
  String get settingsTitle;

  /// No description provided for @accountSection.
  ///
  /// In pt, this message translates to:
  /// **'Conta'**
  String get accountSection;

  /// No description provided for @preferencesSection.
  ///
  /// In pt, this message translates to:
  /// **'Preferências'**
  String get preferencesSection;

  /// No description provided for @appInfoSection.
  ///
  /// In pt, this message translates to:
  /// **'Sobre o app'**
  String get appInfoSection;

  /// No description provided for @themeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Tema escuro'**
  String get themeLabel;

  /// No description provided for @languageLabel.
  ///
  /// In pt, this message translates to:
  /// **'Idioma'**
  String get languageLabel;

  /// No description provided for @languagePtBr.
  ///
  /// In pt, this message translates to:
  /// **'Português (BR)'**
  String get languagePtBr;

  /// No description provided for @languageEn.
  ///
  /// In pt, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @appVersion.
  ///
  /// In pt, this message translates to:
  /// **'Versão 0.1.0'**
  String get appVersion;

  /// No description provided for @appDescription.
  ///
  /// In pt, this message translates to:
  /// **'Template de Clean Architecture com BLoC, DDD e Feature-based.'**
  String get appDescription;

  /// No description provided for @weatherTitle.
  ///
  /// In pt, this message translates to:
  /// **'Tempo'**
  String get weatherTitle;

  /// No description provided for @weatherCity.
  ///
  /// In pt, this message translates to:
  /// **'São Paulo, BR'**
  String get weatherCity;

  /// No description provided for @weatherLoading.
  ///
  /// In pt, this message translates to:
  /// **'Carregando clima...'**
  String get weatherLoading;

  /// No description provided for @weatherError.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar o clima'**
  String get weatherError;

  /// No description provided for @weatherRetry.
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get weatherRetry;

  /// No description provided for @weatherHumidity.
  ///
  /// In pt, this message translates to:
  /// **'Umidade'**
  String get weatherHumidity;

  /// No description provided for @weatherWindSpeed.
  ///
  /// In pt, this message translates to:
  /// **'Vento'**
  String get weatherWindSpeed;

  /// No description provided for @weatherFeelsLike.
  ///
  /// In pt, this message translates to:
  /// **'Sensação'**
  String get weatherFeelsLike;

  /// No description provided for @weatherLastUpdated.
  ///
  /// In pt, this message translates to:
  /// **'Atualizado às {time}'**
  String weatherLastUpdated(String time);

  /// No description provided for @weatherClearSky.
  ///
  /// In pt, this message translates to:
  /// **'Céu limpo'**
  String get weatherClearSky;

  /// No description provided for @weatherMainlyClear.
  ///
  /// In pt, this message translates to:
  /// **'Predominantemente limpo'**
  String get weatherMainlyClear;

  /// No description provided for @weatherPartlyCloudy.
  ///
  /// In pt, this message translates to:
  /// **'Parcialmente nublado'**
  String get weatherPartlyCloudy;

  /// No description provided for @weatherOvercast.
  ///
  /// In pt, this message translates to:
  /// **'Nublado'**
  String get weatherOvercast;

  /// No description provided for @weatherFog.
  ///
  /// In pt, this message translates to:
  /// **'Névoa'**
  String get weatherFog;

  /// No description provided for @weatherDrizzle.
  ///
  /// In pt, this message translates to:
  /// **'Garoa'**
  String get weatherDrizzle;

  /// No description provided for @weatherRain.
  ///
  /// In pt, this message translates to:
  /// **'Chuva'**
  String get weatherRain;

  /// No description provided for @weatherSnow.
  ///
  /// In pt, this message translates to:
  /// **'Neve'**
  String get weatherSnow;

  /// No description provided for @weatherRainShowers.
  ///
  /// In pt, this message translates to:
  /// **'Pancadas de chuva'**
  String get weatherRainShowers;

  /// No description provided for @weatherThunderstorm.
  ///
  /// In pt, this message translates to:
  /// **'Trovoada'**
  String get weatherThunderstorm;

  /// No description provided for @weatherUnknown.
  ///
  /// In pt, this message translates to:
  /// **'Clima desconhecido'**
  String get weatherUnknown;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In pt, this message translates to:
  /// **'Credenciais inválidas'**
  String get errorInvalidCredentials;

  /// No description provided for @errorNetwork.
  ///
  /// In pt, this message translates to:
  /// **'Sem conexão com a internet'**
  String get errorNetwork;

  /// No description provided for @errorServer.
  ///
  /// In pt, this message translates to:
  /// **'Erro no servidor, tente novamente'**
  String get errorServer;

  /// No description provided for @errorUnknown.
  ///
  /// In pt, this message translates to:
  /// **'Erro inesperado'**
  String get errorUnknown;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
