// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Template';

  @override
  String get loginTitle => 'Entrar';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailHint => 'seu@email.com';

  @override
  String get passwordLabel => 'Senha';

  @override
  String get loginButton => 'Entrar';

  @override
  String get logoutButton => 'Sair';

  @override
  String get homeTitle => 'Início';

  @override
  String homeWelcome(String name) {
    return 'Bem-vindo, $name!';
  }

  @override
  String get homeExploreComponents => 'Explore os componentes Flutter abaixo.';

  @override
  String get sectionButtons => 'Botões';

  @override
  String get sectionProgress => 'Indicadores de Progresso';

  @override
  String get progressLabel => 'Progresso';

  @override
  String get progressIndeterminate => 'Indeterminado';

  @override
  String get sectionChips => 'Chips';

  @override
  String get sectionSliderSwitch => 'Slider & Switch';

  @override
  String get notificationsLabel => 'Notificações';

  @override
  String get notificationsSubtitle => 'Receber alertas do app';

  @override
  String get sectionListTiles => 'Itens de Lista';

  @override
  String get sectionCards => 'Cards';

  @override
  String get statLayers => 'Camadas';

  @override
  String get statFeatures => 'Features';

  @override
  String get statTests => 'Testes';

  @override
  String get snackbarMessage => 'SnackBar disparado!';

  @override
  String get dialogButton => 'Diálogo';

  @override
  String get dialogTitle => 'AlertDialog';

  @override
  String get dialogContent =>
      'Exemplo de diálogo modal com ações. Use AlertDialog para confirmações e informações importantes.';

  @override
  String get dialogClose => 'Fechar';

  @override
  String get listTileTheme => 'Tema';

  @override
  String get listTileThemeSubtitle => 'Light / Dark mode';

  @override
  String get listTileLanguage => 'Idioma';

  @override
  String get listTileLanguageSubtitle => 'PT-BR / EN';

  @override
  String get listTileSecurity => 'Segurança';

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
  String get settingsTitle => 'Configurações';

  @override
  String get accountSection => 'Conta';

  @override
  String get preferencesSection => 'Preferências';

  @override
  String get appInfoSection => 'Sobre o app';

  @override
  String get themeLabel => 'Tema escuro';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get languagePtBr => 'Português (BR)';

  @override
  String get languageEn => 'English';

  @override
  String get appVersion => 'Versão 0.1.0';

  @override
  String get appDescription =>
      'Template de Clean Architecture com BLoC, DDD e Feature-based.';

  @override
  String get weatherTitle => 'Tempo';

  @override
  String get weatherCity => 'São Paulo, BR';

  @override
  String get weatherLoading => 'Carregando clima...';

  @override
  String get weatherError => 'Não foi possível carregar o clima';

  @override
  String get weatherRetry => 'Tentar novamente';

  @override
  String get weatherHumidity => 'Umidade';

  @override
  String get weatherWindSpeed => 'Vento';

  @override
  String get weatherFeelsLike => 'Sensação';

  @override
  String weatherLastUpdated(String time) {
    return 'Atualizado às $time';
  }

  @override
  String get weatherClearSky => 'Céu limpo';

  @override
  String get weatherMainlyClear => 'Predominantemente limpo';

  @override
  String get weatherPartlyCloudy => 'Parcialmente nublado';

  @override
  String get weatherOvercast => 'Nublado';

  @override
  String get weatherFog => 'Névoa';

  @override
  String get weatherDrizzle => 'Garoa';

  @override
  String get weatherRain => 'Chuva';

  @override
  String get weatherSnow => 'Neve';

  @override
  String get weatherRainShowers => 'Pancadas de chuva';

  @override
  String get weatherThunderstorm => 'Trovoada';

  @override
  String get weatherUnknown => 'Clima desconhecido';

  @override
  String get errorInvalidCredentials => 'Credenciais inválidas';

  @override
  String get errorNetwork => 'Sem conexão com a internet';

  @override
  String get errorServer => 'Erro no servidor, tente novamente';

  @override
  String get errorUnknown => 'Erro inesperado';
}
