import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/feature/cart/presentation/screen/checkout_summary_screen.dart';
import 'package:mini_shop_app/feature/cart/presentation/screen/order_success_screen.dart';
import 'package:mini_shop_app/feature/home/model/product_model.dart';
import 'package:mini_shop_app/feature/home/presentation/screen/home_screen.dart';
import 'package:mini_shop_app/feature/home/presentation/screen/product_details_screen.dart';
import 'package:mini_shop_app/feature/navbar/presentation/screen/navbar_screen.dart';
import 'package:mini_shop_app/feature/splash/presentation/splash_screen.dart';

class AppRoute {
  // Route Paths
  static const String splash = '/';
  static const String homeScreen = '/homeScreen';
  static const String navbarScreen = '/navbarScreen';
  static const String productDetails = '/product/:id';
  static const String checkoutSummary = '/checkout-summary';
  static const String orderSuccess = '/order-success';

  // Route List
  static final List<RouteBase> routes = [
    GoRoute(
      path: splash,
      name: 'splash',
      builder: (context, state) => SplashScreen(key: state.pageKey),
    ),
    GoRoute(
      path: homeScreen,
      name: 'homeScreen',
      builder: (context, state) => HomeScreen(key: state.pageKey),
    ),
    GoRoute(
      path: navbarScreen,
      name: 'navbarScreen',
      builder: (context, state) => NavbarScreen(key: state.pageKey),
    ),
    GoRoute(
      path: productDetails,
      name: 'productDetails',
      builder: (context, state) {
        final productId = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
        final extra = state.extra;
        final initialProduct = extra is ProductModel ? extra : null;
        return ProductDetailsScreen(
          key: state.pageKey,
          productId: productId,
          initialProduct: initialProduct,
        );
      },
    ),
    GoRoute(
      path: checkoutSummary,
      name: 'checkoutSummary',
      builder: (context, state) => CheckoutSummaryScreen(key: state.pageKey),
    ),
    GoRoute(
      path: orderSuccess,
      name: 'orderSuccess',
      builder: (context, state) {
        final extra = state.extra;
        final productTitle = extra is String ? extra : null;
        return OrderSuccessScreen(
          key: state.pageKey,
          productTitle: productTitle,
        );
      },
    ),
  ];
}

final rootNavigatorKey = GlobalKey<NavigatorState>();

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoute.splash,
    navigatorKey: rootNavigatorKey,
    debugLogDiagnostics: false,
    routes: AppRoute.routes,
  );
});
