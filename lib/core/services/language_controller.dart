import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../localization/app_language.dart';
import 'local_storage_service.dart';

final languageControllerProvider =
    StateNotifierProvider<LanguageController, Locale>((ref) {
  final storage = ref.watch(localStorageServiceProvider);
  return LanguageController(storage);
});

class LanguageController extends StateNotifier<Locale> {
  LanguageController(this._storage)
      : super(AppLanguage.fromCode(_storage.readLanguageCode()).locale);

  final LocalStorageService _storage;

  Future<void> selectLanguage(AppLanguage language) async {
    state = language.locale;
    await _storage.saveLanguageCode(language.code);
  }
}
