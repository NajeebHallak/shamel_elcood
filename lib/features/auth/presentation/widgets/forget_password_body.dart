import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/core/wigets/app_animate.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_text_form_fild.dart';
import 'package:al_attrash/features/auth/presentation/widgets/dark_blur_overlay.dart';
import 'package:al_attrash/features/auth/presentation/widgets/glass_container.dart';
import 'package:al_attrash/features/auth/presentation/widgets/magical_button.dart';
import 'package:al_attrash/features/auth/presentation/widgets/magical_logo.dart';
import 'package:al_attrash/features/auth/presentation/widgets/sign_up_or_log_in_prompt.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class ForgetPasswordBody extends StatelessWidget {
  const ForgetPasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Stack(
      children: [
        // 🌟 1. Background Image
        Positioned.fill(
          child: Image.asset('assets/images/mages.png', fit: BoxFit.cover),
        ),

        // 🌟 2. Lottie Animated Particles
        Positioned.fill(
          child: Opacity(
            opacity: 0.6,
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

        // 🌟 4. Main Glassmorphism Content
        SafeArea(
          child: Theme(
            data: Theme.of(context).copyWith(
              brightness: Brightness.dark,
              colorScheme: Theme.of(context).colorScheme.copyWith(
                brightness: Brightness.dark,
                primary: Colors.white,
                onPrimary: Colors.black, // النص يظهر أسود على الزر الأبيض
                onSurface: Colors.white,
                primaryContainer: Colors.white.withValues(alpha: 0.1),
              ),
              textTheme: Theme.of(context).textTheme.apply(
                bodyColor: Colors.white,
                displayColor: Colors.white,
              ),
            ),
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              behavior: HitTestBehavior.opaque,
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 500.rW),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: Consts.kPadding,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // 🌟 اللوغو السينمائي الذي يظهر من العدم ببطء وأناقة (1200ms)
                          const MagicalLogo(delayInMs: 200, durationInMs: 1200),
                          AppGap.h20,

                          // ✍️ عنوان استعادة كلمة المرور بتأثير الكتابة الحية
                          AppTypewriterText(
                            text: l10n.resetPassword,
                            delayInMs: 900,
                            characterDuration: const Duration(milliseconds: 65),
                            style: AppTextStyle.textStyleInLogInSignUpTitle(context),
                            textAlign: TextAlign.center,
                          ),
                          AppGap.h10,

                          // ✍️ النص الإرشادي بتأثير الكتابة الحية
                          AppTypewriterText(
                            text: l10n.enterUserNameToResetPassword,
                            delayInMs: 1600,
                            characterDuration: const Duration(milliseconds: 35),
                            style: AppTextStyle.textStyleInLogInSignUp(context),
                            textAlign: TextAlign.center,
                          ),
                          AppGap.h32,

                          // الحاوية الزجاجية مع تأثير الصعود المتسلسل
                          AppAnimate(
                            type: AppAnimateType.bottomToTop,
                            delayInMs: 2200,
                            durationInMs: 800,
                            offsetFraction: 0.15,
                            child: GlassContainer(
                              child: Column(
                                children: [
                                  // حقل اسم المستخدم
                                  AppAnimate(
                                    type: AppAnimateType.bottomToTop,
                                    delayInMs: 2500,
                                    durationInMs: 650,
                                    child: CustomTextFormField(
                                      labelText: l10n.userName,
                                      prefixIcon: Icons.person,
                                      keyboardType: TextInputType.text,
                                    ),
                                  ),
                                  AppGap.h32,

                                  // زر إرسال الرمز
                                  AppAnimate(
                                    type: AppAnimateType.bottomToTop,
                                    delayInMs: 2800,
                                    durationInMs: 650,
                                    enableHover: true,
                                    hoverScale: 1.02,
                                    child: MagicalButton(
                                      text: l10n.sendCode,
                                      onPressed: () {
                                        ToastHelper.showSuccess(
                                          context,
                                          message: l10n.passwordResetRequestSent,
                                          l10n: l10n,
                                        );
                                      },
                                    ),
                                  ),
                                  AppGap.h20,

                                  // رابط العودة لتسجيل الدخول
                                  AppAnimate(
                                    type: AppAnimateType.bottomToTop,
                                    delayInMs: 3100,
                                    durationInMs: 650,
                                    child: SignUpOrLogInPrompt(
                                      firstText: l10n.rememberedPassword,
                                      secondText: l10n.logIn,
                                      onTap: () {
                                        GoRouter.of(context).pop();
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          AppGap.h32,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
