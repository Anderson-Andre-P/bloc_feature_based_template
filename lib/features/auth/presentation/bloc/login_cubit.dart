import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<bool> {
  LoginCubit() : super(true); // true = password obscured

  void togglePasswordVisibility() => emit(!state);
}
