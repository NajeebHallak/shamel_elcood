import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class AccountInfoTile extends StatelessWidget {
  final String thelabelText;
  final String theTitleText;
  final IconData icon;
  final bool showDivider;

  const AccountInfoTile({
    super.key,
    required this.thelabelText,
    required this.theTitleText,
    required this.icon,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.rH),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // 1️⃣ حاوية الأيقونة الملونة بدرجة ناعمة
              Container(
                padding: EdgeInsets.all(9.rW),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12.rW),
                ),
                child: Icon(
                  icon,
                  size: 18.rSp,
                  color: colorScheme.primary,
                ),
              ),

              SizedBox(width: 12.rW),

              // 2️⃣ تفاصيل المعلومة (العنوان الفرعي والقيمة)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      thelabelText,
                      style: AppTextStyle.textStylelabel(context).copyWith(
                        fontSize: 11.5.rSp,
                        color: colorScheme.onSurfaceVariant.withValues(
                          alpha: 0.8,
                        ),
                      ),
                    ),
                    AppGap.h4,
                    Text(
                      theTitleText.trim().isNotEmpty ? theTitleText : '—',
                      style: AppTextStyle.textStyleTitleBold(context).copyWith(
                        fontSize: 14.5.rSp,
                        color: colorScheme.onSurface,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),

          // 3️⃣ فاصل أنيق خفيف بين العناصر
          if (showDivider)
            Padding(
              padding: EdgeInsets.only(top: 8.rH),
              child: Divider(
                color: colorScheme.outlineVariant.withValues(alpha: 0.35),
                thickness: 0.8,
                height: 12.rH,
              ),
            ),
        ],
      ),
    );
  }
}
