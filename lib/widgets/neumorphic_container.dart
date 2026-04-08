import 'package:flutter/material.dart';

class NeumorphicContainer extends StatelessWidget {
  final Widget child;
  final double radius;
  final Color? color;
  final Offset offset;
  final double blur;
  final double spread;
  final bool isInnerShadow;
  final EdgeInsetsGeometry? padding;

  const NeumorphicContainer({
    super.key,
    required this.child,
    this.radius = 20,
    this.color,
    this.offset = const Offset(10, 10),
    this.blur = 20,
    this.spread = 1,
    this.isInnerShadow = false,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bgColor = color ?? (isDark ? const Color(0xFF1E1E2E) : Colors.grey[200]!);
    
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.5) : Colors.grey[500]!,
            offset: offset,
            blurRadius: blur,
            spreadRadius: spread,
          ),
          BoxShadow(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
            offset: -offset,
            blurRadius: blur,
            spreadRadius: spread,
          ),
        ],
      ),
      child: child,
    );
  }
}
