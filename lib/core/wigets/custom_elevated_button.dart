import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color;
  final double? widthFactor;
  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.color,
    this.widthFactor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return FractionallySizedBox(
      widthFactor: widthFactor ?? 0.9,
      child: SizedBox(
        height: Consts.kHeightButtonsTitle, // ارتفاع مريح وأنيق للزر الصغير
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: color, // 👈 أخذ اللون الرئيسي من الثيم
            foregroundColor: colorScheme
                .onPrimary, // لون النص والأيقونة المتباين فوق الـ Primary
            elevation: 3, // بروز خفيف
            shadowColor: colorScheme.primary.withValues(
              alpha: 0.3,
            ), // ظل ناعم بلون الثيم الرئيسي
            shape: RoundedRectangleBorder(
              borderRadius: Consts.kBorderRadius, // انحناء حواف عصري
            ),
            padding: Consts.kPadding,
          ),
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.textStyleButtonTitle(context),
          ),
        ),
      ),
    );
  }
}
