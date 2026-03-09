import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

/// Decorative Islamic geometric pattern painted behind card content.
///
/// Uses a subtle repeated star-and-polygon motif at low opacity.
class IslamicPatternDecoration extends StatelessWidget {
  const IslamicPatternDecoration({
    super.key,
    required this.child,
    this.opacity = 0.04,
    this.patternColor,
    this.borderRadius,
  });

  final Widget child;
  final double opacity;
  final Color? patternColor;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = patternColor ??
        (isDark ? AppColors.primaryDark : AppColors.primaryLight);

    // Temporary safety guard for physical Android devices where repeated
    // custom painting across many list items can cause jank/ANR on low-end
    // GPUs. Keep visuals stable and prioritize responsiveness.
    final shouldSkipPatternOnAndroid =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

    // Skip painting when effectively transparent to avoid unnecessary work
    // on low-end devices.
    if (opacity <= 0 || shouldSkipPatternOnAndroid) {
      return ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(20),
        child: child,
      );
    }

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(20),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          child,
          Positioned.fill(
            child: IgnorePointer(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _IslamicPatternPainter(
                    color: color.withValues(alpha: opacity),
                  ),
                  isComplex: true,
                  willChange: false,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IslamicPatternPainter extends CustomPainter {
  _IslamicPatternPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // Lighter density to reduce overdraw and jank in scrolling lists.
    const spacing = 64.0;
    const starSize = 9.0;

    for (double x = 0; x < size.width + spacing; x += spacing) {
      for (double y = 0; y < size.height + spacing; y += spacing) {
        _drawStar(canvas, Offset(x, y), starSize, paint);
      }
    }
  }

  void _drawStar(Canvas canvas, Offset center, double size, Paint paint) {
    final path = Path();
    const points = 8;

    for (int i = 0; i < points; i++) {
      final angle = (math.pi * 2 * i) / points - math.pi / 2;
      final outerX = center.dx + size * math.cos(angle);
      final outerY = center.dy + size * math.sin(angle);

      final innerAngle = angle + math.pi / points;
      final innerX = center.dx + (size * 0.4) * math.cos(innerAngle);
      final innerY = center.dy + (size * 0.4) * math.sin(innerAngle);

      if (i == 0) {
        path.moveTo(outerX, outerY);
      } else {
        path.lineTo(outerX, outerY);
      }
      path.lineTo(innerX, innerY);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _IslamicPatternPainter old) =>
      old.color != color;
}

/// Gold-bordered card with subtle Islamic pattern.
///
/// Use for premium / highlight cards (countdown, Ramadan banner).
class IslamicCard extends StatelessWidget {
  const IslamicCard({
    super.key,
    required this.child,
    this.showBorder = false,
    this.borderColor,
    this.patternOpacity = 0.04,
    this.elevation = 0,
    this.padding = const EdgeInsets.all(20),
    this.gradient,
  });

  final Widget child;
  final bool showBorder;
  final Color? borderColor;
  final double patternOpacity;
  final double elevation;
  final EdgeInsetsGeometry padding;
  final LinearGradient? gradient;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(20);

    return Card(
      elevation: elevation,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: showBorder
            ? BorderSide(
                color: borderColor ?? AppColors.goldAccent.withValues(alpha: 0.3),
                width: 1.5,
              )
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          gradient: gradient,
          color: gradient == null ? theme.cardTheme.color : null,
        ),
        child: IslamicPatternDecoration(
          opacity: patternOpacity,
          borderRadius: radius,
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}
