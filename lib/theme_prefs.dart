import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Encrypted theme preference; Android secure storage uses Android Keystore.
class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _key = 'app_theme_mode';

  static Future<bool> loadThemeMode() async {
    final mode = await _storage.read(key: _key);
    return mode != 'light'; // Default to the original dark theme.
  }

  static Future<void> saveThemeMode(bool isDarkMode) async {
    await _storage.write(key: _key, value: isDarkMode ? 'dark' : 'light');
  }
}
