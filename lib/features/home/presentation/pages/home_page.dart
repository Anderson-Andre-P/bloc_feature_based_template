import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/app_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../bloc/home_cubit.dart';
import '../widgets/component_section.dart';
import '../widgets/welcome_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<AuthBloc>()),
        BlocProvider(create: (_) => HomeCubit()),
      ],
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  double _sliderValue = 0.7;
  bool _switchValue = true;
  final Set<String> _selectedChips = {'Flutter'};

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.homeTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline_rounded),
            tooltip: context.l10n.settingsTitle,
            onPressed: () => context.go(AppRoutes.settings),
          ),
        ],
      ),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          final name = state is AuthAuthenticated ? state.user.firstName : '';
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
            children: [
              WelcomeCard(userName: name),
              const SizedBox(height: 28),
              _buildButtonsSection(context, colorScheme),
              const SizedBox(height: 28),
              _buildProgressSection(colorScheme),
              const SizedBox(height: 28),
              _buildChipsSection(),
              const SizedBox(height: 28),
              _buildSliderSection(colorScheme),
              const SizedBox(height: 28),
              _buildListSection(colorScheme),
              const SizedBox(height: 28),
              _buildCardsSection(colorScheme),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showDialog(context),
        icon: const Icon(Icons.info_outline_rounded),
        label: const Text('Dialog'),
      ),
    );
  }

  Widget _buildButtonsSection(BuildContext context, ColorScheme colorScheme) {
    return ComponentSection(
      title: 'Buttons',
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.check, size: 18),
            label: const Text('Filled'),
          ),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit_outlined, size: 18),
            label: const Text('Outlined'),
          ),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.info_outline, size: 18),
            label: const Text('Text'),
          ),
          IconButton.filled(
            onPressed: () {},
            icon: const Icon(Icons.favorite_rounded),
          ),
          IconButton.outlined(
            onPressed: () {},
            icon: const Icon(Icons.share_rounded),
          ),
          FilledButton.tonal(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('SnackBar disparado!'),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                action: SnackBarAction(label: 'OK', onPressed: () {}),
              ),
            ),
            child: const Text('SnackBar'),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection(ColorScheme colorScheme) {
    return ComponentSection(
      title: 'Progress Indicators',
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Progresso', style: Theme.of(context).textTheme.bodyMedium),
                            Text('${(_sliderValue * 100).round()}%',
                                style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: _sliderValue,
                            minHeight: 8,
                            backgroundColor: colorScheme.surfaceContainerHighest,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text('Indeterminado'),
                        const SizedBox(height: 8),
                        const LinearProgressIndicator(),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  SizedBox(
                    width: 56,
                    height: 56,
                    child: CircularProgressIndicator(
                      value: _sliderValue,
                      strokeWidth: 6,
                      backgroundColor: colorScheme.surfaceContainerHighest,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChipsSection() {
    const options = ['Flutter', 'BLoC', 'Clean Arch', 'DDD', 'Dart'];
    return ComponentSection(
      title: 'Chips',
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        children: options.map((label) {
          final selected = _selectedChips.contains(label);
          return FilterChip(
            label: Text(label),
            selected: selected,
            onSelected: (val) => setState(() {
              if (val) {
                _selectedChips.add(label);
              } else {
                _selectedChips.remove(label);
              }
            }),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSliderSection(ColorScheme colorScheme) {
    return ComponentSection(
      title: 'Slider & Switch',
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Notificações'),
              subtitle: const Text('Receber alertas do app'),
              secondary: Icon(
                _switchValue ? Icons.notifications_active_rounded : Icons.notifications_off_rounded,
                color: colorScheme.primary,
              ),
              value: _switchValue,
              onChanged: (v) => setState(() => _switchValue = v),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Row(
                children: [
                  Icon(Icons.volume_down_rounded, color: colorScheme.onSurfaceVariant),
                  Expanded(
                    child: Slider(
                      value: _sliderValue,
                      onChanged: (v) => setState(() => _sliderValue = v),
                    ),
                  ),
                  Icon(Icons.volume_up_rounded, color: colorScheme.onSurfaceVariant),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListSection(ColorScheme colorScheme) {
    final items = [
      (Icons.palette_outlined, 'Tema', 'Light / Dark mode'),
      (Icons.language_outlined, 'Idioma', 'PT-BR / EN'),
      (Icons.security_outlined, 'Segurança', 'Secure Storage'),
      (Icons.api_outlined, 'API', 'Clean Architecture'),
    ];
    return ComponentSection(
      title: 'List Tiles',
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: items.map((item) {
            final (icon, title, subtitle) = item;
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: colorScheme.primaryContainer,
                child: Icon(icon, color: colorScheme.onPrimaryContainer, size: 20),
              ),
              title: Text(title),
              subtitle: Text(subtitle),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {},
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildCardsSection(ColorScheme colorScheme) {
    return ComponentSection(
      title: 'Cards',
      child: Row(
        children: [
          Expanded(
            child: _StatCard(
              icon: Icons.layers_rounded,
              label: 'Camadas',
              value: '3',
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatCard(
              icon: Icons.widgets_rounded,
              label: 'Features',
              value: '3',
              color: colorScheme.secondary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatCard(
              icon: Icons.bug_report_outlined,
              label: 'Testes',
              value: '11',
              color: colorScheme.tertiary,
            ),
          ),
        ],
      ),
    );
  }

  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.info_rounded),
        title: const Text('AlertDialog'),
        content: const Text(
          'Exemplo de diálogo modal com ações. '
          'Use AlertDialog para confirmações e informações importantes.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Fechar')),
          FilledButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK')),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: color.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(value,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold, color: color)),
            Text(label,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}
