import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mini_shop_app/feature/cart/presentation/screen/cart_screen.dart';
import 'package:mini_shop_app/feature/cart/presentation/widget/cart_summary_bar.dart';
import 'package:mini_shop_app/feature/cart/provider/cart_controller.dart';
import 'package:mini_shop_app/feature/home/model/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _wrapWithApp(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    minTextAdapt: true,
    builder: (_, _) => MaterialApp(home: child),
  );
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets(r'CartSummaryBar shows subtotal, $5 delivery charge, and total', (
    WidgetTester tester,
  ) async {
    var tapped = false;

    await tester.pumpWidget(
      _wrapWithApp(
        Scaffold(
          body: CartSummaryBar(
            selectedItemCount: 2,
            selectedSubtotal: 40.0,
            isDark: false,
            onCheckout: () => tapped = true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Subtotal'), findsOneWidget);
    expect(find.text('\$40.00'), findsOneWidget);
    expect(find.text('Delivery Charge'), findsOneWidget);
    expect(find.text('\$5.00'), findsOneWidget);
    expect(find.text('Total (2 items)'), findsOneWidget);
    expect(find.text('\$45.00'), findsOneWidget);

    await tester.tap(find.text('Checkout'));
    await tester.pump();
    expect(tapped, isTrue);
  });

  testWidgets('CartScreen displays empty state then updates when item added', (
    WidgetTester tester,
  ) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: _wrapWithApp(const CartScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Your Cart is Empty'), findsOneWidget);

    const sampleProduct = ProductModel(
      id: 99,
      title: 'Wireless Headphones',
      description: 'Noise cancelling',
      category: 'electronics',
      price: 50.0,
      discountPercentage: 10.0,
      rating: 4.7,
      stock: 5,
      images: ['https://example.com/headphones.png'],
      thumbnail: 'https://example.com/headphones.png',
    );

    container.read(cartControllerProvider.notifier).addToCart(sampleProduct);
    await tester.pumpAndSettle();

    expect(find.text('Wireless Headphones'), findsOneWidget);
    expect(find.text('\$45.00'), findsWidgets);
    expect(find.text('\$5.00'), findsOneWidget);
    expect(find.text('\$50.00'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);
    expect(find.text('\$95.00'), findsOneWidget);
  });
}
