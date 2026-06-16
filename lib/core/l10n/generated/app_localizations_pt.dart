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
  String get errorInvalidCredentials => 'Credenciais inválidas';

  @override
  String get errorNetwork => 'Sem conexão com a internet';

  @override
  String get errorServer => 'Erro no servidor, tente novamente';

  @override
  String get errorUnknown => 'Erro inesperado';
}
