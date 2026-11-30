import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/core/utils/user_helper.dart';
import 'package:al_attrash/core/wigets/custom_elevated_button.dart';
import 'package:al_attrash/features/setting/data/model/user_model.dart';
import 'package:al_attrash/features/setting/presentation/cubit/manage_user/manage_user_cubit.dart';
import 'package:al_attrash/features/setting/presentation/cubit/user_profile/user_profile_cubit.dart';
import 'package:al_attrash/features/setting/presentation/widgets/content_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class UpdateAccountAlertDialog extends StatelessWidget {
  final AppLocalizations l10n;
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final ColorScheme colorScheme;
  final UserModel user;

  const UpdateAccountAlertDialog({
    super.key,
    required this.l10n,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.colorScheme,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ManageUserCubit, ManageUserState>(
      listener: (context, state) async {
        if (state is UpdateUserSuccess) {
          // تحديث الكاش بالقيم الجديدة
          final updated = state.user;
          await UserHelper.saveUser(updated);

          if (context.mounted) {
            GoRouter.of(context).pop();
            ToastHelper.showSuccess(
              context,
              l10n: l10n,
              message: l10n.changesSavedSuccessfully,
            );
            // تحديث واجهة المستخدم فوراً
            BlocProvider.of<UserProfileCubit>(context).getUserProfile(
              userId: updated.id,
            );
          }
        } else if (state is ManageUserFailure) {
          ToastHelper.showError(
            context,
            l10n: l10n,
            message: state.errorMessage,
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is ManageUserLoading;

        return AlertDialog(
          title: Text(
            l10n.updateTheAccount,
            style: AppTextStyle.textStyleTitleBold(context),
          ),
          content: Form(
            key: formKey,
            child: ContentAlertDialog(
              l10n: l10n,
              nameController: nameController,
              emailController: emailController,
            ),
          ),
          actions: [
            // زر الإلغاء
            FractionallySizedBox(
              widthFactor: 0.34,
              child: CustomElevatedButton(
                text: l10n.cancel,
                color: colorScheme.secondary,
                onPressed: () {
                  if (!isLoading) {
                    GoRouter.of(context).pop();
                  }
                },
              ),
            ),
            // زر الحفظ
            CustomElevatedButton(
              text: isLoading ? '...' : l10n.confirm,
              onPressed: () {
                if (isLoading) return;
                if (formKey.currentState!.validate()) {
                  final fullName = nameController.text.trim();
                  final nameParts = fullName.split(' ');
                  final firstName = nameParts.first;
                  final lastName = nameParts.length > 1
                      ? nameParts.sublist(1).join(' ')
                      : user.lastName;

                  final updatedUser = user.copyWith(
                    firstName: firstName,
                    lastName: lastName,
                    email: emailController.text.trim(),
                  );

                  BlocProvider.of<ManageUserCubit>(context).updateUser(
                    updatedUser,
                  );
                }
              },
              color: colorScheme.primary,
              widthFactor: 0.44,
            ),
          ],
        );
      },
    );
  }
}
