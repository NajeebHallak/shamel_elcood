import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class CustomEmptyWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subTitle;
  final String iconText;
  final Widget iconInBotton;
  final void Function()? onPressed;
  const CustomEmptyWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subTitle,
    required this.iconText,
    required this.iconInBotton,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.rW),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🎨 أيقونة أنيقة بداخل دائرة خلفية ناعمة
            Container(
              padding: EdgeInsets.all(28.rW),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 90.rW, color: colorScheme.primary),
            ),
            AppGap.h24,
            Text(
              title,
              style: AppTextStyle.textStyleTitleBold(
                context,
              ).copyWith(fontSize: 22.rW, color: colorScheme.onSurface),
            ),
            AppGap.h8,
            Text(
              subTitle,
              textAlign: TextAlign.center,
              style: AppTextStyle.textStylelabel(
                context,
              ).copyWith(color: colorScheme.onSurfaceVariant, height: 1.4),
            ),
            AppGap.h32,

            // 🟢 زر الانتقال لصفحة طلباتي
            SizedBox(
              width: double.infinity,
              height: 51.rH,
              child: ElevatedButton.icon(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.rW),
                  ),
                  elevation: 0,
                ),
                icon: iconInBotton,
                label: Text(
                  iconText,
                  style: AppTextStyle.textStyleTitleBold(
                    context,
                  ).copyWith(fontSize: 16.rW, color: colorScheme.onPrimary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
