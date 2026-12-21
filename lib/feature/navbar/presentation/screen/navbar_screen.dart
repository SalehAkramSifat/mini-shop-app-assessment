import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/feature/cart/presentation/screen/cart_screen.dart';
import 'package:mini_shop_app/feature/home/presentation/screen/home_screen.dart';
import 'package:mini_shop_app/feature/navbar/controller/navbar_controller.dart';
import 'package:mini_shop_app/feature/navbar/presentation/widget/custom_bottom_nav_bar.dart';
import 'package:mini_shop_app/feature/navbar/presentation/widget/navbar_tab_item.dart';
import 'package:mini_shop_app/feature/settings/presentation/settings_screen.dart';

class NavbarScreen extends ConsumerWidget {
  const NavbarScreen({super.key});

  static const List<Widget> _screens = [
    HomeScreen(),
    CartScreen(),
    SettingsScreen(),
  ];

  static const List<NavbarItemData> _navItems = [
    NavbarItemData(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home_outlined,
    ),
    NavbarItemData(
      label: 'Cart',
      icon: Icons.shopping_cart_outlined,
      activeIcon: Icons.shopping_cart_outlined,
    ),
    NavbarItemData(
      label: 'Settings',
      icon: Icons.settings_outlined,
      activeIcon: Icons.settings_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navbarIndexProvider);
    final currentIndex = selectedIndex < _screens.length ? selectedIndex : 0;
    final isDark = context.isDarkMode;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : AppColors.scaffoldLight,
      body: IndexedStack(index: currentIndex, children: _screens),
      bottomNavigationBar: CustomBottomNavBar(
        items: _navItems,
        currentIndex: currentIndex,
        isDark: isDark,
        onTap: (index) {
          ref.read(navbarIndexProvider.notifier).setIndex(index);
        },
      ),
    );
  }
}
