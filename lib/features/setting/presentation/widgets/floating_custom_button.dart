import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class FloatingCustomButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? iconColor;

  const FloatingCustomButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    // 🎨 تحديد خلفية الزر من الثيم أو التخصيص
    return Container(
      width: MediaQuery.of(context).size.width * 0.85,
      height: Consts.kHeightButtonsTitle,
      decoration: BoxDecoration(
        color: backgroundColor ?? colorScheme.primaryContainer,
        borderRadius: Consts.kBorderRadius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
            blurRadius: 16,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: Consts.kBorderRadius,
          onTap: onPressed,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 1️⃣ النص بالمنتصف ولونه مأخوذ من الثيم أو التخصيص
              Text(
                text,
                style: AppTextStyle.textStyleButton(
                  context,
                ).copyWith(color: textColor ?? colorScheme.onSurface),
              ),

              // 2️⃣ الأيقونة يساراً ولونها مأخوذ من الثيم أو التخصيص
              Positioned(
                left: 16.rW,
                child: Icon(
                  icon,
                  color: iconColor ?? colorScheme.primary,
                  size: Consts.kSizedIcon,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
