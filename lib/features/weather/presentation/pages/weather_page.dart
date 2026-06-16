import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/l10n/l10n.dart';
import '../../domain/entities/weather_entity.dart';
import '../cubit/weather_cubit.dart';
import '../cubit/weather_state.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<WeatherCubit>()..loadWeather(),
      child: const _WeatherView(),
    );
  }
}

class _WeatherView extends StatelessWidget {
  const _WeatherView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.weatherTitle),
        actions: [
          BlocBuilder<WeatherCubit, WeatherState>(
            builder: (context, state) => IconButton(
              icon: const Icon(Icons.refresh_rounded),
              tooltip: l10n.weatherRetry,
              onPressed: () => context.read<WeatherCubit>().loadWeather(),
            ),
          ),
        ],
      ),
      body: BlocBuilder<WeatherCubit, WeatherState>(
        builder: (context, state) {
          return switch (state) {
            WeatherLoading() => const Center(child: CircularProgressIndicator()),
            WeatherLoaded(:final weather) => _WeatherContent(weather: weather),
            WeatherError() => _ErrorView(onRetry: () => context.read<WeatherCubit>().loadWeather()),
            _ => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}

class _WeatherContent extends StatelessWidget {
  final WeatherEntity weather;

  const _WeatherContent({required this.weather});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
      children: [
        _buildHeroCard(context, colorScheme, textTheme, l10n),
        const SizedBox(height: 24),
        _buildStatsRow(colorScheme, textTheme, l10n),
        const SizedBox(height: 24),
        _buildInfoCard(colorScheme, textTheme, l10n),
        const SizedBox(height: 16),
        Center(
          child: Text(
            l10n.weatherLastUpdated(_formatTime(weather.time)),
            style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroCard(BuildContext context, ColorScheme colorScheme,
      TextTheme textTheme, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colorScheme.primary, colorScheme.tertiary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.weatherCity,
                    style: textTheme.titleMedium?.copyWith(
                      color: colorScheme.onPrimary.withValues(alpha: 0.85),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _weatherDescription(weather.weatherCode, l10n),
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onPrimary.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
              Icon(
                _weatherIcon(weather.weatherCode),
                size: 56,
                color: colorScheme.onPrimary,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            '${weather.temperature.toStringAsFixed(1)}°C',
            style: textTheme.displayLarge?.copyWith(
              color: colorScheme.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(ColorScheme colorScheme, TextTheme textTheme, AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.water_drop_outlined,
            label: l10n.weatherHumidity,
            value: '${weather.humidity}%',
            color: colorScheme.secondary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.air_rounded,
            label: l10n.weatherWindSpeed,
            value: '${weather.windSpeed.toStringAsFixed(1)} km/h',
            color: colorScheme.tertiary,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(ColorScheme colorScheme, TextTheme textTheme, AppLocalizations l10n) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Open-Meteo API',
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                )),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.link_rounded, size: 16, color: colorScheme.onSurfaceVariant),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'api.open-meteo.com — gratuita, sem chave de API',
                    style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.architecture_rounded, size: 16, color: colorScheme.onSurfaceVariant),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'DataSource → Repository → UseCase → Cubit → UI',
                    style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(String isoTime) {
    try {
      final parts = isoTime.split('T');
      if (parts.length < 2) return isoTime;
      final timeParts = parts[1].split(':');
      if (timeParts.length < 2) return isoTime;
      return '${timeParts[0]}:${timeParts[1]}';
    } catch (_) {
      return isoTime;
    }
  }

  String _weatherDescription(int code, AppLocalizations l10n) {
    if (code == 0) return l10n.weatherClearSky;
    if (code == 1) return l10n.weatherMainlyClear;
    if (code == 2) return l10n.weatherPartlyCloudy;
    if (code == 3) return l10n.weatherOvercast;
    if (code == 45 || code == 48) return l10n.weatherFog;
    if (code >= 51 && code <= 57) return l10n.weatherDrizzle;
    if (code >= 61 && code <= 67) return l10n.weatherRain;
    if (code >= 71 && code <= 77) return l10n.weatherSnow;
    if (code >= 80 && code <= 82) return l10n.weatherRainShowers;
    if (code >= 95) return l10n.weatherThunderstorm;
    return l10n.weatherUnknown;
  }

  IconData _weatherIcon(int code) {
    if (code == 0) return Icons.wb_sunny_rounded;
    if (code <= 2) return Icons.wb_cloudy_rounded;
    if (code == 3) return Icons.cloud_rounded;
    if (code == 45 || code == 48) return Icons.foggy;
    if (code <= 57) return Icons.grain_rounded;
    if (code <= 67) return Icons.water_rounded;
    if (code <= 77) return Icons.ac_unit_rounded;
    if (code <= 82) return Icons.umbrella_rounded;
    return Icons.thunderstorm_rounded;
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
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      color: color.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 12),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_rounded, size: 64, color: colorScheme.onSurfaceVariant),
            const SizedBox(height: 16),
            Text(l10n.weatherError,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(l10n.weatherRetry),
            ),
          ],
        ),
      ),
    );
  }
}
