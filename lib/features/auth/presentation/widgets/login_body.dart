import 'package:al_attrash/core/localization/l10n/app_localizations.dart'
    show AppLocalizations;
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_log_in_body.dart';
import 'package:al_attrash/features/auth/presentation/widgets/dark_blur_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class LoginBody extends StatelessWidget {
  const LoginBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 🌟 1. Background Image
        Positioned.fill(
          child: Image.asset('assets/images/mages.png', fit: BoxFit.cover),
        ),

        // 🌟 2. Lottie Animated Particles (Stateless!)
        Positioned.fill(
          child: Opacity(
            opacity: 0.6, // لجعل الأنيميشن يندمج مع الصورة
            child: Lottie.network(
              'https://lottie.host/80cba007-8e6c-48b4-be71-cfd16f8490a6/4qXj8n054M.json',
              fit: BoxFit.cover,
              repeat: true,
              animate: true,
              errorBuilder: (context, error, stackTrace) => const SizedBox(),
            ),
          ),
        ),

        // 🌟 3. Dark Overlay / Blur effect for readability
        const Positioned.fill(child: DarkBlurOverlay()),

        // 🌟 3. The Login Body (Glassmorphism Container)
        SafeArea(
          child: Center(
            child: BlocConsumer<LoginCubit, LoginState>(
              listener: (context, state) {
                AppLocalizations l10n = AppLocalizations.of(context)!;
                if (state is LoginSuccess) {
                  ToastHelper.showSuccess(
                    context,
                    message: state.successMessage,
                    l10n: l10n,
                  );
                  // التنقل إلى الصفحة الرئيسية باستخدام GoRouter بدلاً من إرجاع Widget
                  GoRouter.of(context).pushReplacement(
                    AppPageName.mainPage,
                  ); // أضف المسار المناسب لديك
                }
                if (state is LoginFailure) {
                  ToastHelper.showError(
                    context,
                    message: state.errorMessag,
                    l10n: l10n,
                  );
                }
              },
              builder: (context, state) {
                bool isload = state is LoginLoading;
                return CustomLogInBody(isLoad: isload);
              },
            ),
          ),
        ),
      ],
    );
  }
}
