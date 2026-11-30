import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/app_animate.dart';
import 'package:al_attrash/core/wigets/custom_elevated_button.dart';
import 'package:al_attrash/features/setting/data/model/user_model.dart';
import 'package:al_attrash/features/setting/presentation/cubit/user_profile/user_profile_cubit.dart';
import 'package:al_attrash/features/setting/presentation/widgets/account_info_tile.dart';
import 'package:al_attrash/features/setting/presentation/widgets/account_section_header.dart';
import 'package:al_attrash/features/setting/presentation/widgets/delete_account_show_dialog.dart';
import 'package:al_attrash/features/setting/presentation/widgets/page_header_tile.dart';
import 'package:al_attrash/features/setting/presentation/widgets/update_account_show_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountBody extends StatelessWidget {
  final UserModel user;

  const AccountBody({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return RefreshIndicator(
      onRefresh: () async {
        await BlocProvider.of<UserProfileCubit>(
          context,
        ).getUserProfile(userId: user.id);
      },
      color: colorScheme.primary,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 12.rH),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1️⃣ كارت الهيدر المميز للأفاتار والمعلومات الأساسية بحركة هادئة وأنيقة
              AppAnimate(
                type: AppAnimateType.scaleUp,
                delayInMs: 150,
                durationInMs: 800,
                curve: Curves.easeOutBack,
                child: PageHeaderTile(user: user),
              ),

              AppGap.h20,

              // 2️⃣ قسم المعلومات الشخصية (مطابقة كاملة لبيانات الـ API الحقيقية)
              AppAnimate(
                type: AppAnimateType.bottomToTop,
                delayInMs: 400,
                durationInMs: 750,
                child: Container(
                  width: double.infinity,
                  padding: Consts.kPadding,
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(20.rW),
                    border: Border.all(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                      width: 1.0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme.shadow.withValues(
                          alpha: isDark ? 0.25 : 0.04,
                        ),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AccountSectionHeader(
                        title: l10n.personalInfo,
                        icon: Icons.person_outline_rounded,
                      ),
                      AppGap.h16,
                      AccountInfoTile(
                        thelabelText: l10n.fullName,
                        theTitleText: user.fullName,
                        icon: Icons.badge_outlined,
                      ),
                      AccountInfoTile(
                        thelabelText: l10n.userName,
                        theTitleText: user.username,
                        icon: Icons.alternate_email_rounded,
                      ),
                      AccountInfoTile(
                        thelabelText: l10n.theEmailIs,
                        theTitleText: user.email,
                        icon: Icons.mail_outline_rounded,
                      ),
                      AccountInfoTile(
                        thelabelText: l10n.phoneNumber,
                        theTitleText: user.phone,
                        icon: Icons.phone_outlined,
                        showDivider: false,
                      ),
                    ],
                  ),
                ),
              ),

              AppGap.h16,

              // 3️⃣ قسم عنوان التوصيل والإقامة
              AppAnimate(
                type: AppAnimateType.bottomToTop,
                delayInMs: 650,
                durationInMs: 750,
                child: Container(
                  width: double.infinity,
                  padding: Consts.kPadding,
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(20.rW),
                    border: Border.all(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                      width: 1.0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme.shadow.withValues(
                          alpha: isDark ? 0.25 : 0.04,
                        ),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AccountSectionHeader(
                        title: l10n.addressInfo,
                        icon: Icons.location_on_outlined,
                      ),
                      AppGap.h16,
                      AccountInfoTile(
                        thelabelText: l10n.city,
                        theTitleText: user.city,
                        icon: Icons.location_city_rounded,
                      ),
                      AccountInfoTile(
                        thelabelText: l10n.streetAndNumber,
                        theTitleText: user.streetAndNumber,
                        icon: Icons.home_outlined,
                      ),
                      AccountInfoTile(
                        thelabelText: l10n.zipCode,
                        theTitleText: user.zipcode,
                        icon: Icons.markunread_mailbox_outlined,
                        showDivider: false,
                      ),
                    ],
                  ),
                ),
              ),

              AppGap.h24,

              // 4️⃣ أزرار الإجراءات المتناسقة بتأثير تفاعلي مع الهوفر
              AppAnimate(
                type: AppAnimateType.bottomToTop,
                delayInMs: 900,
                durationInMs: 650,
                enableHover: true,
                hoverScale: 1.02,
                child: CustomElevatedButton(
                  color: colorScheme.primary,
                  text: l10n.updateTheAccount,
                  widthFactor: 1.0,
                  onPressed: () {
                    UpdateAccountSowDialog.show(
                      context: context,
                      l10n: l10n,
                      user: user,
                    );
                  },
                ),
              ),
              AppGap.h12,
              AppAnimate(
                type: AppAnimateType.bottomToTop,
                delayInMs: 1100,
                durationInMs: 650,
                enableHover: true,
                hoverScale: 1.02,
                child: CustomElevatedButton(
                  color: colorScheme.error,
                  text: l10n.deleteAccount,
                  widthFactor: 1.0,
                  onPressed: () {
                    DeleteAccounShowtDialog.show(
                      context: context,
                      l10n: l10n,
                      userId: user.id ?? 2,
                    );
                  },
                ),
              ),

              AppGap.h24,
            ],
          ),
        ),
      ),
    );
  }
}
