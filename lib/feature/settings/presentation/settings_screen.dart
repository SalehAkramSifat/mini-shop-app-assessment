import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';
import 'package:mini_shop_app/core/constants/app_strings.dart';
import 'package:mini_shop_app/core/extensions/build_context_extensions.dart';
import 'package:mini_shop_app/core/theme/app_theme_provider.dart';
import 'package:mini_shop_app/core/widgets/custom_appbar.dart';
import 'package:mini_shop_app/feature/settings/presentation/widget/settings_info_row.dart';
import 'package:mini_shop_app/feature/settings/presentation/widget/settings_section_card.dart';
import 'package:mini_shop_app/feature/settings/presentation/widget/settings_theme_tile.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final themeMode = ref.watch(appThemeProvider);
    final themeNotifier = ref.read(appThemeProvider.notifier);

    final bgColor = isDark ? AppColors.backgroundDark : AppColors.scaffoldLight;
    final titleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: CustomAppbar(
        mode: AppBarMode.textOnly,
        showBackIcon: false,
        centerTitle: false,
        title: 'Settings',
        fontSize: 20.sp,
        fontWeight: FontWeight.w700,
        backgroundColor: bgColor,
        titleColor: titleColor,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SettingsSectionCard(
              title: 'Appearance',
              isDark: isDark,
              child: SettingsThemeTile(
                themeMode: themeMode,
                isDark: isDark,
                onToggleDark: themeNotifier.toggleTheme,
                onSelectMode: (mode) {
                  switch (mode) {
                    case ThemeMode.light:
                      themeNotifier.setLightTheme();
                    case ThemeMode.dark:
                      themeNotifier.setDarkTheme();
                    case ThemeMode.system:
                      themeNotifier.setSystemTheme();
                  }
                },
              ),
            ),
            SizedBox(height: 18.h),
            SettingsSectionCard(
              title: 'About App',
              isDark: isDark,
              child: Column(
                children: [
                  SettingsInfoRow(
                    icon: Icons.storefront_outlined,
                    label: 'App Name',
                    value: AppStrings.appName,
                    isDark: isDark,
                  ),
                  SizedBox(height: 12.h),
                  Divider(height: 1, color: borderColor),
                  SizedBox(height: 12.h),
                  SettingsInfoRow(
                    icon: Icons.info_outline_rounded,
                    label: 'Version',
                    value: AppStrings.appVersion,
                    isDark: isDark,
                  ),
                  SizedBox(height: 12.h),
                  Divider(height: 1, color: borderColor),
                  SizedBox(height: 12.h),
                  SettingsInfoRow(
                    icon: Icons.cloud_outlined,
                    label: 'Product API',
                    value: 'DummyJSON',
                    isDark: isDark,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
