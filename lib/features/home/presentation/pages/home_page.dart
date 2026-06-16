import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/app_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<AuthBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.homeTitle),
          actions: [
            IconButton(
              icon: const Icon(Icons.person),
              onPressed: () => context.go(AppRoutes.profile),
            ),
          ],
        ),
        body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final name = state is AuthAuthenticated ? state.user.fullName : '';
            return Center(
              child: Text(
                context.l10n.homeWelcome(name),
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            );
          },
        ),
      ),
    );
  }
}
