import 'package:flutter/material.dart';
import 'dart:ui';

class AppColors {
  static const Color darkBg = Color(0xFF1E293B);
  static const Color accentCyan = Color(0xFF22D3EE);
  static const Color accentPink = Color(0xFFFB7185);
  static const Color accentGreen = Color(0xFF34D399);
  static const Color glassBorder = Color(0x33FFFFFF);
  static const Color glassBg = Color(0x1AFFFFFF);
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsets padding;

  const GlassCard({super.key, 
    required this.child,
    this.borderRadius = 20,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.glassBg,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: AppColors.glassBorder),
          ),
          child: child,
        ),
      ),
    );
  }
}
