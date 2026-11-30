import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ConfirmDeleteDialog extends StatelessWidget {
  final String title;
  final String content;
  final String confirmText;
  final String cancelText;
  final VoidCallback onConfirm;

  const ConfirmDeleteDialog({
    super.key,
    this.title = 'تأكيد الحذف',
    required this.content,
    this.confirmText = 'حذف',
    this.cancelText = 'إلغاء',
    required this.onConfirm,
  });

  /// دالة مساعدة ستاتيك لسهولة الاستدعاء مباشرة من أي مكان
  static Future<void> show(
    BuildContext context, {
    String title = 'تأكيد الحذف',
    required String content,
    String confirmText = 'حذف',
    String cancelText = 'إلغاء',
    required VoidCallback onConfirm,
  }) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => ConfirmDeleteDialog(
        title: title,
        content: content,
        confirmText: confirmText,
        cancelText: cancelText,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.r16.rW),
      ),
      title: Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: colorScheme.error,
            size: 24.rW,
          ),
          AppGap.w8,
          Text(
            title,
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(fontSize: 16.rSp),
          ),
        ],
      ),
      content: Text(
        content,
        style: AppTextStyle.textStylelabel(
          context,
        ).copyWith(fontSize: 13.rSp, color: colorScheme.onSurfaceVariant),
      ),
      actions: [
        TextButton(
          onPressed: () => GoRouter.of(context).pop(),
          child: Text(
            cancelText,
            style: TextStyle(
              color: colorScheme.onSurfaceVariant,
              fontSize: 12.rSp,
            ),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: colorScheme.error,
            foregroundColor: colorScheme.onError,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.r8.rW),
            ),
          ),
          onPressed: () {
            GoRouter.of(context).pop(); // إغلاق الدايالوج أولاً
            onConfirm(); // تنفيذ أكشن الحذف
          },
          child: Text(
            confirmText,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.rSp),
          ),
        ),
      ],
    );
  }
}
