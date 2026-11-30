import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class AddEditCategoryHeader extends StatelessWidget {
  final bool isEditing;

  const AddEditCategoryHeader({super.key, required this.isEditing});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.rW),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primary.withValues(alpha: 0.12),
            colorScheme.primary.withValues(alpha: 0.03),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(24.rW),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(14.rW),
            decoration: BoxDecoration(
              color: colorScheme.primary,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              isEditing
                  ? Icons.workspace_premium_rounded
                  : Icons.category_rounded,
              color: colorScheme.onPrimary,
              size: 28.rW,
            ),
          ),
          AppGap.w16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isEditing ? 'تعديل قسم موجود' : 'إنشاء قسم جديد',
                  style: AppTextStyle.textStyleTitleBold(
                    context,
                  ).copyWith(fontSize: 16.rW),
                ),
                AppGap.h4,
                Text(
                  isEditing
                      ? 'قم بتحديث التفاصيل واضغط حفظ للتغييرات'
                      : 'حدد اسماً مميزاً ووصفاً شاملاً للقسم الجديد',
                  style: AppTextStyle.textStylelabel(context).copyWith(
                    fontSize: 12.rW,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
