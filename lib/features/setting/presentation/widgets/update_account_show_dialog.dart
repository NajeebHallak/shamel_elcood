import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/setting/data/model/user_model.dart';
import 'package:al_attrash/features/setting/presentation/cubit/manage_user/manage_user_cubit.dart';
import 'package:al_attrash/features/setting/presentation/cubit/user_profile/user_profile_cubit.dart';
import 'package:al_attrash/features/setting/presentation/widgets/update_account_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpdateAccountSowDialog extends StatelessWidget {
  final ColorScheme colorScheme;
  final GlobalKey<FormState> formKey;
  final AppLocalizations l10n;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final UserModel user;

  const UpdateAccountSowDialog({
    super.key,
    required this.colorScheme,
    required this.formKey,
    required this.l10n,
    required this.nameController,
    required this.emailController,
    required this.user,
  });

  static Future<void> show({
    required BuildContext context,
    required AppLocalizations l10n,
    required UserModel user,
  }) {
    final nameController = TextEditingController(text: user.fullName);
    final emailController = TextEditingController(text: user.email);
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    final manageUserCubit = BlocProvider.of<ManageUserCubit>(context);
    final userProfileCubit = BlocProvider.of<UserProfileCubit>(context);

    return showDialog(
      context: context,
      builder: (dialogContext) {
        return MultiBlocProvider(
          providers: [
            BlocProvider.value(value: manageUserCubit),
            BlocProvider.value(value: userProfileCubit),
          ],
          child: UpdateAccountSowDialog(
            colorScheme: Theme.of(dialogContext).colorScheme,
            formKey: formKey,
            l10n: l10n,
            nameController: nameController,
            emailController: emailController,
            user: user,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return UpdateAccountAlertDialog(
      colorScheme: colorScheme,
      emailController: emailController,
      formKey: formKey,
      l10n: l10n,
      nameController: nameController,
      user: user,
    );
  }
}
