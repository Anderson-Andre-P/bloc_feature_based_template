import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../storage/secure_storage_service.dart';
import '../utils/constants.dart';

class LocaleCubit extends Cubit<Locale> {
  final SecureStorageService _storage;

  LocaleCubit(this._storage) : super(const Locale('pt'));

  Future<void> loadLocale() async {
    final saved = await _storage.read(StorageKeys.locale);
    if (saved != null) emit(Locale(saved));
  }

  Future<void> setLocale(Locale locale) async {
    await _storage.write(StorageKeys.locale, locale.languageCode);
    emit(locale);
  }
}
