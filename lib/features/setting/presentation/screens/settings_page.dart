import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/wigets/app_animate.dart';
import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:al_attrash/features/setting/presentation/widgets/floating_custom_button.dart';
import 'package:al_attrash/features/setting/presentation/widgets/language_floating_custom_button.dart';
import 'package:al_attrash/features/setting/presentation/widgets/logout_show_dialog.dart';
import 'package:al_attrash/features/setting/presentation/widgets/theme_floating_custom_button.dart';
import 'package:al_attrash/features/setting/presentation/widgets/user_profile_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    MainLayoutCubit? cubit;
    try {
      cubit = BlocProvider.of<MainLayoutCubit>(context);
    } catch (_) {
      cubit = null;
    }

    // إذا كانت الصفحة مفتوحة بشكل مستقل خارج الـ MainPage
    if (cubit == null) {
      return const _SettingsContentBody();
    }

    // 🎯 حل مشكلة IndexedStack: إعادة تشغيل الأنيميشن في كل مرة يدخل فيها المستخدم لتبويب الإعدادات
    return BlocBuilder<MainLayoutCubit, MainLayoutState>(
      buildWhen: (_, _) => true,
      builder: (context, state) {
        final isSettingsVisible = cubit!.currentIndex == 4;

        if (!isSettingsVisible) {
          return const SizedBox.shrink();
        }

        return const _SettingsContentBody();
      },
    );
  }
}

class _SettingsContentBody extends StatelessWidget {
  const _SettingsContentBody();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            // 🎯 توسيط المحتوى رأسياً في منتصف الشاشة بدقة
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 24.rH),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ✍️ عنوان الصفحة بتأثير الكتابة الحية الرائع
                    AppTypewriterText(
                      text: l10n.settings,
                      delayInMs: 150,
                      characterDuration: const Duration(milliseconds: 65),
                      style: AppTextStyle.textStyleTitleBold(
                        context,
                      ).copyWith(fontSize: 24.rSp),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 32.rH),

                    // 🌟 بطاقة البروفايل التفاعلية بحركة بروز من العدم scaleFromZero
                    AppAnimate(
                      type: AppAnimateType.scaleFromZero,
                      delayInMs: 350,
                      durationInMs: 750,
                      curve: Curves.easeOutBack,
                      enableHover: true,
                      hoverScale: 1.02,
                      enableGlow: true,
                      glowColor: colorScheme.primary.withValues(alpha: 0.25),
                      child: const UserProfileCard(),
                    ),

                    // 1️⃣ الثيم والمظهر (Theme) بحركة صعود تدريجية
                    AppGap.h24,
                    const AppAnimate(
                      type: AppAnimateType.bottomToTop,
                      delayInMs: 550,
                      durationInMs: 650,
                      child: ThemeFloatingCustomButton(),
                    ),

                    // 2️⃣ لغة التطبيق (Language) بحركة صعود تدريجية
                    AppGap.h24,
                    const AppAnimate(
                      type: AppAnimateType.bottomToTop,
                      delayInMs: 750,
                      durationInMs: 650,
                      child: LanguageFloatingCustomButton(),
                    ),

                    // 3️⃣ تسجيل الخروج (Log Out) بحركة صعود تفاعلية
                    AppGap.h24,
                    AppAnimate(
                      type: AppAnimateType.bottomToTop,
                      delayInMs: 950,
                      durationInMs: 650,
                      enableHover: true,
                      hoverScale: 1.02,
                      child: FloatingCustomButton(
                        icon: Icons.logout_rounded,
                        text: l10n.logout,
                        textColor: colorScheme.error,
                        iconColor: colorScheme.error,
                        onPressed: () {
                          LogoutShowDialog.show(context: context, l10n: l10n);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
