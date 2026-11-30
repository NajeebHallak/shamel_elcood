import 'package:al_attrash/core/localization/l10n/app_localizations.dart'
    show AppLocalizations;
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/toast_helper.dart' show ToastHelper;
import 'package:al_attrash/features/auth/presentation/cubit/sign_up/sign_up_cubit.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_sign_up_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignUpBlocConsumer extends StatelessWidget {
  const SignUpBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpState>(
      // 1️⃣ الـ listener: مخصص للتوست والتنقل فقط عند تغير الحالة
      listener: (context, state) {
        AppLocalizations l10n = AppLocalizations.of(context)!;
        if (state is SignUpSuccess) {
          ToastHelper.showSuccess(
            context,
            message: state.successMessage,
            l10n: l10n,
          );
          // التنقل إلى الصفحة الرئيسية باستخدام GoRouter بدلاً من إرجاع Widget
          GoRouter.of(
            context,
          ).pushReplacement(AppPageName.logInPage); // أضف المسار المناسب لديك
        }
        if (state is SignUpFailure) {
          ToastHelper.showError(
            context,
            message: state.errorMeassga,
            l10n: l10n,
          );
        }
      },
      // 2️⃣ الـ builder: مخصص لرسم الواجهة فقط بناءً على الحالة
      builder: (context, state) {
        final isLoading = state is SignUpLoading;
        return CustomSignUpBody(isLoad: isLoading);
      },
    );
  }
}
