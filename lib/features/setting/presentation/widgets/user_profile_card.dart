import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/user_helper.dart';
import 'package:al_attrash/core/wigets/app_animate.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UserProfileCard extends StatelessWidget {
  const UserProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: MediaQuery.of(context).size.width * 0.85,
      padding: EdgeInsets.symmetric(
        horizontal: 16.rW,
        vertical: 12.rH,
      ),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: Consts.kBorderRadius,
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.25),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: isDark ? 0.3 : 0.08,
            ),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: Consts.kBorderRadius,
          onTap: () {
            GoRouter.of(context).push(AppPageName.accountPage);
          },
          child: Row(
            children: [
              // 🌟 أفتار بحرف اسم المستخدم يظهر بحركة ScaleFromZero ناعمة
              AppAnimate(
                type: AppAnimateType.scaleFromZero,
                delayInMs: 450,
                durationInMs: 500,
                curve: Curves.easeOutBack,
                child: CircleAvatar(
                  radius: 22.rW,
                  backgroundColor: colorScheme.primary,
                  child: Text(
                    UserHelper.userFirstLetter,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17.rW,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.rW),

              // اسم المستخدم والبريد بحركة دخول انسيابية
              Expanded(
                child: AppAnimate(
                  type: AppAnimateType.startToEnd,
                  delayInMs: 520,
                  durationInMs: 500,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        UserHelper.userFullName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.textStyleTitleBold(
                          context,
                        ).copyWith(fontSize: 16.rSp),
                      ),
                      SizedBox(height: 2.rH),
                      Text(
                        UserHelper.userEmail.isNotEmpty
                            ? UserHelper.userEmail
                            : l10n.accountInformation,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.textStyleSubTitle(context)
                            .copyWith(
                              fontSize: 12.rW,
                              color: colorScheme.onSurface
                                  .withValues(alpha: 0.6),
                            ),
                      ),
                    ],
                  ),
                ),
              ),

              // سهم توجيه أنيق بحركة انزلاق ناعمة
              AppAnimate(
                type: AppAnimateType.endToStart,
                delayInMs: 600,
                durationInMs: 500,
                child: Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 15.rW,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
