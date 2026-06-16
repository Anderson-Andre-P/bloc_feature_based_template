import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../storage/secure_storage_service.dart';
import '../utils/constants.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final SecureStorageService _storage;

  ThemeCubit(this._storage) : super(ThemeMode.system);

  Future<void> loadTheme() async {
    final saved = await _storage.read(StorageKeys.themeMode);
    if (saved == 'dark') {
      emit(ThemeMode.dark);
    } else if (saved == 'light') {
      emit(ThemeMode.light);
    } else {
      emit(ThemeMode.system);
    }
  }

  Future<void> toggleTheme() async {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await _storage.write(StorageKeys.themeMode, next == ThemeMode.dark ? 'dark' : 'light');
    emit(next);
  }
}
