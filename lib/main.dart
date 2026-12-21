import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/network/network.dart';
import 'package:mini_shop_app/core/storage/local_storage_service.dart';
import 'package:mini_shop_app/core/storage/secure_storage_service.dart';
import 'package:mini_shop_app/core/utils/app_provider_observer.dart';

import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Future.wait([
    SecureStorageService.init(),
    LocalStorageService.init(),
  ]);

  AuthInterceptor.onUnauthorized = () {
    SecureStorageService().clearAuthData();
  };

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    ProviderScope(observers: [AppProviderObserver()], child: const MyApp()),
  );
}
