import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/theme_toggle.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<ProfileBloc>()..add(const ProfileLoadRequested(1))),
        BlocProvider.value(value: sl<ThemeCubit>()),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.profileTitle),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: context.l10n.logoutButton,
              onPressed: () => sl<AuthBloc>().add(AuthLogoutRequested()),
            ),
          ],
        ),
        body: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ProfileLoaded) {
              return ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  ProfileAvatar(imageUrl: state.user.avatar, name: state.user.fullName),
                  const SizedBox(height: 8),
                  Text(
                    state.user.email,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const Divider(height: 32),
                  const ThemeToggle(),
                ],
              );
            }
            if (state is ProfileError) {
              return Center(child: Text(context.l10n.errorServer));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
