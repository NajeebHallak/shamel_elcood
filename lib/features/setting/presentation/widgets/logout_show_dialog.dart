import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/setting/presentation/widgets/logout_alert_dialog.dart';
import 'package:flutter/material.dart';

class LogoutShowDialog extends StatelessWidget {
  final ColorScheme colorScheme;
  final AppLocalizations l10n;

  const LogoutShowDialog({
    super.key,
    required this.colorScheme,
    required this.l10n,
  });

  /// 👈 دالة الاستدعاء المباشرة لتسهيل الاستخدام من أي مكان في الـ UI
  static Future<void> show({
    required BuildContext context,
    required AppLocalizations l10n,
  }) {
    return showDialog(
      context: context,
      builder: (dialogContext) {
        final colorScheme = Theme.of(dialogContext).colorScheme;

        return LogoutShowDialog(colorScheme: colorScheme, l10n: l10n);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return LogoutAlertDialog(colorScheme: colorScheme, l10n: l10n);
  }
}
