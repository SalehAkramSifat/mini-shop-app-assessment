import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/storage/local_storage_service.dart';

final appThemeProvider = NotifierProvider<AppThemeNotifier, ThemeMode>(
  AppThemeNotifier.new,
);

class AppThemeNotifier extends Notifier<ThemeMode> {
  bool _isDisposed = false;
  bool _userChangedTheme = false;

  LocalStorageService get _storage => ref.read(localStorageProvider);

  @override
  ThemeMode build() {
    _isDisposed = false;
    _userChangedTheme = false;
    ref.onDispose(() => _isDisposed = true);

    final cached = LocalStorageService.cachedThemeMode;
    if (cached != null) {
      return _parseThemeMode(cached);
    }

    Future.microtask(_loadSavedTheme);
    return ThemeMode.system;
  }

  ThemeMode _parseThemeMode(String mode) {
    return switch (mode) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> _loadSavedTheme() async {
    final String? savedTheme = await _storage.getThemeMode();
    if (_isDisposed || _userChangedTheme || savedTheme == null) return;
    state = _parseThemeMode(savedTheme);
  }

  void setLightTheme() {
    _userChangedTheme = true;
    state = ThemeMode.light;
    _storage.saveThemeMode('light');
  }

  void setDarkTheme() {
    _userChangedTheme = true;
    state = ThemeMode.dark;
    _storage.saveThemeMode('dark');
  }

  void setSystemTheme() {
    _userChangedTheme = true;
    state = ThemeMode.system;
    _storage.saveThemeMode('system');
  }

  void toggleTheme() {
    final isCurrentlyDark =
        state == ThemeMode.dark ||
        (state == ThemeMode.system &&
            WidgetsBinding.instance.platformDispatcher.platformBrightness ==
                Brightness.dark);
    if (isCurrentlyDark) {
      setLightTheme();
    } else {
      setDarkTheme();
    }
  }
}
