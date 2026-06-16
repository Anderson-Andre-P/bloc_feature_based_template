import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/l10n/l10n.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_state.dart';
import '../widgets/login_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<AuthBloc>(),
      child: Scaffold(
        appBar: AppBar(title: Text(context.l10n.loginTitle)),
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthFailureState) {
              final msg = _resolveMessage(context, state.message);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
            }
          },
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return const Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24),
                child: LoginForm(),
              ),
            );
          },
        ),
      ),
    );
  }

  String _resolveMessage(BuildContext context, String key) {
    final l10n = context.l10n;
    switch (key) {
      case 'errorInvalidCredentials':
        return l10n.errorInvalidCredentials;
      case 'errorNetwork':
        return l10n.errorNetwork;
      default:
        return l10n.errorServer;
    }
  }
}
