import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/features/setting/data/model/user_model.dart';
import 'package:flutter/material.dart';

class PageHeaderTile extends StatelessWidget {
  final UserModel user;

  const PageHeaderTile({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final displayName = user.fullName.trim().isNotEmpty
        ? user.fullName
        : user.username;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 20.rH),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primaryContainer.withValues(alpha: 0.35),
            colorScheme.surface,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(24.rW),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.12),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 1️⃣ أفتار بحرف الاسم الأول الحقيقي من الـ API
          Container(
            padding: EdgeInsets.all(4.rW),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withValues(alpha: 0.15),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(
                color: colorScheme.primary.withValues(alpha: 0.3),
                width: 2.0,
              ),
            ),
            child: CircleAvatar(
              radius: 42.rW,
              backgroundColor: colorScheme.primary,
              child: Text(
                user.firstLetter,
                style: TextStyle(
                  color: colorScheme.onPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: 32.rSp,
                ),
              ),
            ),
          ),

          AppGap.h12,

          // 2️⃣ الاسم الكامل للمستخدم
          Text(
            displayName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(fontSize: 20.rSp),
          ),

          AppGap.h8,

          // 3️⃣ شارة اسم المستخدم التقني (@username)
          if (user.username.isNotEmpty)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.rW, vertical: 4.rH),
              decoration: BoxDecoration(
                color: colorScheme.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(20.rW),
                border: Border.all(
                  color: colorScheme.primary.withValues(alpha: 0.2),
                  width: 1.0,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.alternate_email_rounded,
                    size: 13.rSp,
                    color: colorScheme.primary,
                  ),
                  AppGap.w4,
                  Flexible(
                    child: Text(
                      user.username,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.textStylelabel(context).copyWith(
                        fontSize: 12.rSp,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          AppGap.h8,

          // 4️⃣ البريد الإلكتروني للمستخدم
          if (user.email.isNotEmpty)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.mail_outline_rounded,
                  size: 14.rSp,
                  color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                ),
                AppGap.w6,
                Flexible(
                  child: Text(
                    user.email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.textStylelabel(context).copyWith(
                      fontSize: 13.rSp,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
