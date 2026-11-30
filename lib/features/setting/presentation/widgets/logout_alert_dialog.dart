import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/user_helper.dart';
import 'package:al_attrash/core/wigets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LogoutAlertDialog extends StatelessWidget {
  const LogoutAlertDialog({
    super.key,
    required this.colorScheme,
    required this.l10n,
  });

  final ColorScheme colorScheme;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.rW),
      ),
      title: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.rW),
            decoration: BoxDecoration(
              color: colorScheme.error.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.logout_rounded,
              color: colorScheme.error,
              size: Consts.kSizedIconTitle,
            ),
          ),
          SizedBox(width: 12.rW),
          Expanded(
            child: Text(
              l10n.logout,
              style: AppTextStyle.textStyleTitleBold(context).copyWith(
                color: colorScheme.error,
                fontSize: 18.rW,
              ),
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppGap.h12,
          Text(
            l10n.logoutWarning,
            style: AppTextStyle.textStyleTitle(context),
          ),
          AppGap.h12,
        ],
      ),
      actionsPadding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 12.rH),
      actions: [
        // زر الإلغاء
        CustomElevatedButton(
          widthFactor: 0.34,
          text: l10n.cancel,
          onPressed: () => GoRouter.of(context).pop(),
          color: colorScheme.secondary,
        ),

        // زر التأكيد وتسجيل الخروج
        CustomElevatedButton(
          widthFactor: 0.44,
          text: l10n.confirm,
          onPressed: () async {
            await UserHelper.logout();
            if (context.mounted) {
              GoRouter.of(context).go(AppPageName.logInPage);
            }
          },
          color: colorScheme.error,
        ),
      ],
    );
  }
}
