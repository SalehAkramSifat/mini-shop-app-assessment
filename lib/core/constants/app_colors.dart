import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ==================== BRAND & ACCENT ====================
  static const Color primary = primaryLight;
  static const Color primaryLight = Color(0xFF1EB96B);
  static const Color primaryDark = Color(0xFF34D399);
  static const Color primarySoftLight = Color(0xFFD6F3DF);
  static const Color primarySoftDark = Color(0xFF1A3A2A);

  // ==================== BASE ====================
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Color(0x00000000);

  // ==================== LIGHT SURFACES & TEXT ====================
  static const Color scaffoldLight = Color(0xFFF8FAFC);
  static const Color cardLight = white;
  static const Color surfaceLight = Color(0xFFF1F5F9);
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color textFormFieldBorder = borderLight;
  static const Color textPrimaryLight = Color(0xFF111827);
  static const Color secondaryLight = Color(0xFF6B7280);
  static const Color textSecondary = secondaryLight;

  // ==================== DARK SURFACES & TEXT ====================
  static const Color backgroundDark = Color(0xFF111418);
  static const Color cardDark = Color(0xFF1B2028);
  static const Color surfaceDark = Color(0xFF232A34);
  static const Color borderDark = Color(0xFF2D3642);
  static const Color textPrimaryDark = Color(0xFFF9FAFB);
  static const Color secondaryDark = Color(0xFF9CA3AF);

  // ==================== SHEET, DRAWER & NAVBAR ====================
  static const Color bottomSheetDark = Color(0xFF161B22);
  static const Color bottomSheetShadowLight = Color(0xFFE5E7EB);
  static const Color bottomSheetShadowDark = Color(0xFF090C10);
  static const Color drawerDark = Color(0xFF161B22);
  static const Color drawerShadowLight = Color(0xFFE5E7EB);
  static const Color drawerShadowDark = Color(0xFF090C10);
  static const Color navbarShadowLight = Color(0x12000000);
  static const Color navbarShadowDark = Color(0x33000000);
  static const Color cardShadowLight = Color(0x0D000000);

  // ==================== E-COMMERCE & STATUS ====================
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color ratingIconColor = Color(0xFFFBBF24);
  static const Color cartBadge = Color(0xFFEF4444);
  static const Color discountBadgeBgLight = Color(0xFFFEF2F2);
  static const Color discountBadgeBgDark = Color(0xFF3B181B);
  static const Color discountBadgeText = Color(0xFFDC2626);
  static const Color strikethroughPrice = Color(0xFF9CA3AF);

  // ==================== SHIMMER PLACEHOLDERS ====================
  static const Color shimmerBaseLight = Color(0xFFE5E7EB);
  static const Color shimmerHighlightLight = Color(0xFFF3F4F6);
  static const Color shimmerBaseDark = Color(0xFF1F2937);
  static const Color shimmerHighlightDark = Color(0xFF374151);

  // ==================== SPLASH BRAND COLORS ====================
  static const Color splashAccent = Color(0xFFF15B3B);
  static const Color splashNavy = Color(0xFF14212E);
}
