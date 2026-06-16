import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/locale/locale_cubit.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../widgets/theme_toggle.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<ThemeCubit>()),
        BlocProvider.value(value: sl<LocaleCubit>()),
        BlocProvider.value(value: sl<AuthBloc>()),
      ],
      child: const _SettingsView(),
    );
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        children: [
          _buildAccountSection(context, colorScheme, l10n),
          const SizedBox(height: 8),
          _buildPreferencesSection(context, colorScheme, l10n),
          const SizedBox(height: 8),
          _buildAppInfoSection(context, colorScheme, l10n),
          const SizedBox(height: 24),
          _buildLogoutButton(context, colorScheme, l10n),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildAccountSection(BuildContext context, ColorScheme colorScheme, AppLocalizations l10n) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is! AuthAuthenticated) return const SizedBox.shrink();
        final user = state.user;
        return _Section(
          title: l10n.accountSection,
          child: Column(
            children: [
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: colorScheme.primaryContainer,
                  child: Text(
                    user.firstName[0].toUpperCase(),
                    style: TextStyle(
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(user.fullName, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(user.email),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPreferencesSection(BuildContext context, ColorScheme colorScheme, AppLocalizations l10n) {
    return _Section(
      title: l10n.preferencesSection,
      child: Column(
        children: [
          const ThemeToggle(),
          const Divider(height: 1, indent: 16, endIndent: 16),
          _LanguageSelector(colorScheme: colorScheme, l10n: l10n),
        ],
      ),
    );
  }

  Widget _buildAppInfoSection(BuildContext context, ColorScheme colorScheme, AppLocalizations l10n) {
    return _Section(
      title: l10n.appInfoSection,
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.info_outline_rounded, color: colorScheme.onSurfaceVariant),
            title: Text(l10n.appVersion),
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          ListTile(
            leading: Icon(Icons.description_outlined, color: colorScheme.onSurfaceVariant),
            title: Text(l10n.appDescription, style: const TextStyle(fontSize: 13)),
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          ListTile(
            leading: Icon(Icons.layers_outlined, color: colorScheme.onSurfaceVariant),
            title: const Text('Clean Architecture + BLoC + DDD'),
            subtitle: const Text('Feature-based structure'),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context, ColorScheme colorScheme, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: OutlinedButton.icon(
        onPressed: () => sl<AuthBloc>().add(AuthLogoutRequested()),
        icon: Icon(Icons.logout_rounded, color: colorScheme.error),
        label: Text(l10n.logoutButton, style: TextStyle(color: colorScheme.error)),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: BorderSide(color: colorScheme.error.withValues(alpha: 0.5)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}

class _LanguageSelector extends StatelessWidget {
  final ColorScheme colorScheme;
  final AppLocalizations l10n;

  const _LanguageSelector({required this.colorScheme, required this.l10n});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale>(
      builder: (context, locale) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              Icon(Icons.language_outlined, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.languageLabel),
                    const SizedBox(height: 8),
                    SegmentedButton<String>(
                      segments: [
                        ButtonSegment(value: 'pt', label: Text(l10n.languagePtBr)),
                        ButtonSegment(value: 'en', label: Text(l10n.languageEn)),
                      ],
                      selected: {locale.languageCode},
                      onSelectionChanged: (selection) =>
                          context.read<LocaleCubit>().setLocale(Locale(selection.first)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;

  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: Text(
            title.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
          ),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: colorScheme.outlineVariant),
          ),
          child: child,
        ),
      ],
    );
  }
}
