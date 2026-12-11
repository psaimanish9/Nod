import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Initialize SharedPreferences in main.dart');
});

class PrefsStorage {
  final SharedPreferences _prefs;
  PrefsStorage(this._prefs);

  static const _lastLoggedUser = "last_logged_username";

  Future<void> saveLastLoggedUsername(String username) =>
      _prefs.setString(_lastLoggedUser, username);

  String? getLastLoggedUsername() => _prefs.getString(_lastLoggedUser);
}

final prefsStorageProvider = Provider<PrefsStorage>((ref) {
  return PrefsStorage(ref.watch(sharedPreferencesProvider));
});
