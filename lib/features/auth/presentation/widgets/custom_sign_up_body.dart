import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/app_animate.dart';
import 'package:al_attrash/features/auth/presentation/widgets/glass_container.dart';
import 'package:al_attrash/features/auth/presentation/widgets/magical_logo.dart';
import 'package:al_attrash/features/auth/presentation/widgets/name_and_num_and_mail_and_password_in_sign.dart';
import 'package:al_attrash/features/auth/presentation/widgets/sign_up_or_log_in_prompt.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class CustomSignUpBody extends StatelessWidget {
  final bool isLoad;
  const CustomSignUpBody({super.key, required this.isLoad});

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;

    return ModalProgressHUD(
      inAsyncCall: isLoad,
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

                      // ✍️ عنوان الترحيب بإنشاء الحساب بتأثير الكتابة الحية
                      AppTypewriterText(
                        text: l10n.welcomeToOurWorld,
                        delayInMs: 900,
                        characterDuration: const Duration(milliseconds: 65),
                        style: AppTextStyle.textStyleInLogInSignUpTitle(context),
                        textAlign: TextAlign.center,
                      ),
                      AppGap.h10,

                      // ✍️ النص الإرشادي بتأثير الكتابة الحية
                      AppTypewriterText(
                        text: l10n.createAccountWelcome,
                        delayInMs: 1800,
                        characterDuration: const Duration(milliseconds: 40),
                        style: AppTextStyle.textStyleInLogInSignUp(context),
                        textAlign: TextAlign.center,
                      ),
                      AppGap.h32,

                      // بطاقة النموذج الزجاجية
                      AppAnimate(
                        type: AppAnimateType.bottomToTop,
                        delayInMs: 2300,
                        durationInMs: 800,
                        offsetFraction: 0.15,
                        child: GlassContainer(
                          child: Column(
                            children: [
                              const NameAndNumAndMailAndPasswordInSign(),

                              AppGap.h20,
                              AppAnimate(
                                type: AppAnimateType.bottomToTop,
                                delayInMs: 3800,
                                durationInMs: 700,
                                child: SignUpOrLogInPrompt(
                                  firstText: l10n.alreadyHaveAccount,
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
    );
  }
}
