import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/setting/presentation/cubit/manage_user/manage_user_cubit.dart';
import 'package:al_attrash/features/setting/presentation/widgets/delete_account_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteAccounShowtDialog extends StatelessWidget {
  final ColorScheme colorScheme;
  final AppLocalizations l10n;
  final int userId;

  const DeleteAccounShowtDialog({
    super.key,
    required this.colorScheme,
    required this.l10n,
    required this.userId,
  });

  /// 👈 دالة الاستدعاء المباشرة لتسهيل الاستخدام من أي مكان في الـ UI
  static Future<void> show({
    required BuildContext context,
    required AppLocalizations l10n,
    int userId = 2,
  }) {
    final manageUserCubit = BlocProvider.of<ManageUserCubit>(context);

    return showDialog(
      context: context,
      builder: (dialogContext) {
        final colorScheme = Theme.of(dialogContext).colorScheme;

        return BlocProvider.value(
          value: manageUserCubit,
          child: DeleteAccounShowtDialog(
            colorScheme: colorScheme,
            l10n: l10n,
            userId: userId,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DeleteAccountAlertDialog(
      colorScheme: colorScheme,
      l10n: l10n,
      userId: userId,
    );
  }
}
