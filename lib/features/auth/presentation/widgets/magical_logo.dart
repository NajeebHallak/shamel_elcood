import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/wigets/app_animate.dart';
import 'package:flutter/material.dart';

/// 🌟 ويدجت اللوغو السينمائي لواجهات الدخول والتسجيل
/// يظهر من العدم (scaleFromZero) بحركة بطيئة وانسيابية وفخمة (1200ms) مع منحنى ارتداد لطيف
class MagicalLogo extends StatelessWidget {
  final double size;
  final int delayInMs;
  final int durationInMs;

  const MagicalLogo({
    super.key,
    this.size = 135.0,
    this.delayInMs = 200,
    this.durationInMs = 1200,
  });

  @override
  Widget build(BuildContext context) {
    return AppAnimate(
      type: AppAnimateType.scaleFromZero,
      delayInMs: delayInMs,
      durationInMs: durationInMs,
      curve: Curves.easeOutBack,
      enableHover: true,
      hoverScale: 1.06,
      enableGlow: true,
      glowColor: Colors.white.withValues(alpha: 0.35),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28.rW),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.35),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
            BoxShadow(
              color: Colors.white.withValues(alpha: 0.12),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.25),
            width: 1.5,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26.rW),
          child: Image.asset(
            'assets/images/logo.png',
            width: size.rW,
            height: size.rH,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
