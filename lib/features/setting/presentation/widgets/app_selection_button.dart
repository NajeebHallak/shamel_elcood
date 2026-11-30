import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class AppSelectionButton extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const AppSelectionButton({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // جلب الألوان مباشرة من ثيم التطبيق
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    final surfaceColor =
        theme.colorScheme.surfaceContainerHighest; // أو theme.cardColor
    final onPrimaryColor = theme.colorScheme.onPrimary;
    final onSurfaceColor = theme.colorScheme.onSurface;

    return InkWell(
      onTap: onTap,
      borderRadius: Consts.kBorderRadius,
      child: AnimatedContainer(
        width: double.infinity,
        alignment: Alignment.center,
        duration: const Duration(milliseconds: 200),
        padding: Consts.kPadding,
        decoration: BoxDecoration(
          // إذا كان مفعلاً يأخذ لون الـ Primary، وإلا لون الـ Surface الخاص بالثيم
          color: isSelected
              ? primaryColor.withValues(alpha: 0.5)
              : surfaceColor,
          borderRadius: Consts.kBorderRadius,
          border: Border.all(
            color: isSelected
                ? primaryColor
                : theme.dividerColor.withValues(alpha: 0.2),
            width: 1.5.rW,
          ),
        ),
        child: Text(
          title,
          style: AppTextStyle.textStyleButton(context).copyWith(
            // تغيير لون النص بناءً على لون العنصر المحدد في الثيم
            color: isSelected ? onPrimaryColor : onSurfaceColor,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
