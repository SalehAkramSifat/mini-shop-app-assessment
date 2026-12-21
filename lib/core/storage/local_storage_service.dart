import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/logging/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

final localStorageProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageService();
});

/// Service responsible for managing non-sensitive app preferences
/// (theme, cart items, onboarding, locale) using [SharedPreferences].
class LocalStorageService {
  static const String _themeKey = 'app_theme';
  static const String _onboardingKey = 'onboarding_completed';
  static const String _localeKey = 'app_locale';

  static SharedPreferences? _prefs;
  static String? _cachedThemeMode;

  final SharedPreferences? _injectedPrefs;

  LocalStorageService({SharedPreferences? prefs}) : _injectedPrefs = prefs;

  static String? get cachedThemeMode => _cachedThemeMode;

  /// Preloads [SharedPreferences] and theme preference before `runApp`.
  static Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      _cachedThemeMode = _prefs?.getString(_themeKey);
    } catch (e, stack) {
      AppLogger.error(
        'LocalStorage init error',
        error: e,
        stackTrace: stack,
      );
    }
  }

  Future<SharedPreferences> _getPrefs() async {
    if (_injectedPrefs != null) return _injectedPrefs;
    return _prefs ??= await SharedPreferences.getInstance();
  }

  // Generic key-value methods
  Future<void> write(String key, String value) async {
    try {
      final prefs = await _getPrefs();
      await prefs.setString(key, value);
    } catch (e, stack) {
      AppLogger.error(
        'LocalStorage write error ($key)',
        error: e,
        stackTrace: stack,
      );
    }
  }

  Future<String?> read(String key) async {
    try {
      final prefs = await _getPrefs();
      return prefs.getString(key);
    } catch (e, stack) {
      AppLogger.error(
        'LocalStorage read error ($key)',
        error: e,
        stackTrace: stack,
      );
      return null;
    }
  }

  Future<void> delete(String key) async {
    try {
      final prefs = await _getPrefs();
      await prefs.remove(key);
    } catch (e, stack) {
      AppLogger.error(
        'LocalStorage delete error ($key)',
        error: e,
        stackTrace: stack,
      );
    }
  }

  // Theme preference
  Future<String?> getThemeMode() async {
    final value = await read(_themeKey);
    if (value != null) {
      _cachedThemeMode = value;
    }
    return value;
  }

  Future<void> saveThemeMode(String mode) async {
    _cachedThemeMode = mode;
    await write(_themeKey, mode);
  }

  // Onboarding flag
  Future<bool> isOnboardingCompleted() async {
    final value = await read(_onboardingKey);
    return value == 'true';
  }

  Future<void> setOnboardingCompleted({bool completed = true}) async {
    await write(_onboardingKey, completed.toString());
  }

  // Locale preference
  Future<String?> getLocale() async => read(_localeKey);

  Future<void> saveLocale(String localeCode) async =>
      write(_localeKey, localeCode);
}
