import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Controls the splash delay before transitioning to the main app screen.
class SplashController extends Notifier<bool> {
  static const Duration _splashDuration = Duration(seconds: 3);

  Timer? _timer;

  @override
  bool build() {
    _timer?.cancel();
    ref.onDispose(() => _timer?.cancel());

    _timer = Timer(_splashDuration, _complete);
    return false;
  }

  void _complete() {
    state = true;
  }
}

final splashControllerProvider =
    NotifierProvider.autoDispose<SplashController, bool>(SplashController.new);
