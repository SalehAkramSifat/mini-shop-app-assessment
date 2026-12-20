import 'package:flutter/material.dart';
import 'package:mini_shop_app/core/constants/app_colors.dart';

class HomeShimmerScope extends StatefulWidget {
  final bool isDark;
  final Widget child;

  const HomeShimmerScope({
    super.key,
    required this.isDark,
    required this.child,
  });

  static Animation<double>? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_ShimmerScopeInherited>()
        ?.notifier;
  }

  @override
  State<HomeShimmerScope> createState() => _HomeShimmerScopeState();
}

class _HomeShimmerScopeState extends State<HomeShimmerScope>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _ShimmerScopeInherited(notifier: _controller, child: widget.child);
  }
}

class _ShimmerScopeInherited extends InheritedNotifier<Animation<double>> {
  const _ShimmerScopeInherited({
    required Animation<double> super.notifier,
    required super.child,
  });
}

/// Animated skeleton block used inside [HomeShimmerScope].
class HomeShimmerBox extends StatelessWidget {
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final BoxShape shape;
  final bool isDark;

  const HomeShimmerBox({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.shape = BoxShape.rectangle,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final baseColor = isDark
        ? AppColors.shimmerBaseDark
        : AppColors.shimmerBaseLight;
    final highlightColor = isDark
        ? AppColors.shimmerHighlightDark
        : AppColors.shimmerHighlightLight;

    final animation = HomeShimmerScope.maybeOf(context);
    final slidePercent = (animation?.value ?? 0.0) * 2 - 1;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        shape: shape,
        borderRadius: shape == BoxShape.circle ? null : borderRadius,
        gradient: LinearGradient(
          begin: Alignment(-1.2 + slidePercent, -0.25),
          end: Alignment(1.2 + slidePercent, 0.25),
          colors: [baseColor, highlightColor, baseColor],
          stops: const [0.1, 0.5, 0.9],
        ),
      ),
    );
  }
}
