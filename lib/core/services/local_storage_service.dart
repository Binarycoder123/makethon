import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences must be overridden in main.');
});

final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageService(ref.watch(sharedPreferencesProvider));
});

class LocalStorageService {
  const LocalStorageService(this._preferences);

  final SharedPreferences _preferences;

  String? readLanguageCode() {
    return _preferences.getString(AppConstants.languagePreferenceKey);
  }

  Future<void> saveLanguageCode(String code) {
    return _preferences.setString(AppConstants.languagePreferenceKey, code);
  }
}
