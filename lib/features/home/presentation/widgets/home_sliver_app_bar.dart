import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/user_helper.dart';
import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:al_attrash/features/product/presentation/cubit/featured_product/featured_product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeSliverAppBar extends StatelessWidget {
  const HomeSliverAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // جلب الاسم الكامل الحقيقي للمستخدم بآمان وتوافق مع اللغة
    final String fullName = UserHelper.userFullName;
    final String userName =
        (fullName.trim().isNotEmpty && fullName != 'زائرنا العزيز')
        ? fullName
        : l10n.dearGuest;

    return SliverAppBar(
      floating: true,
      pinned: true,
      elevation: 0,
      scrolledUnderElevation: 2.0,
      backgroundColor: colorScheme.surface,
      surfaceTintColor: colorScheme.primary,
      centerTitle: false,
      automaticallyImplyLeading: false,
      expandedHeight: 100.rH,
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                colorScheme.primary.withValues(alpha: 0.08),
                colorScheme.surface,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.rW, vertical: 8.rH),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 1️⃣ + 2️⃣ منطقة المستخدم (الأفتار والاسم) مع إمكانية النقر للانتقال للملف الشخصي
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        BlocProvider.of<MainLayoutCubit>(
                          context,
                        ).emitChangePage(4);
                      },
                      borderRadius: BorderRadius.circular(16.rW),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: colorScheme.primary.withValues(
                                    alpha: 0.15,
                                  ),
                                  blurRadius: 10.0,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              radius: 23.rW,
                              backgroundColor: colorScheme.primary,
                              child: Text(
                                userName != l10n.dearGuest &&
                                        userName.isNotEmpty
                                    ? userName[0].toUpperCase()
                                    : '✨',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18.rW,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 14.rW),

                          // نصوص الترحيب البسيطة والأنيقة
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.welcomeUser,
                                  style:
                                      AppTextStyle.textStyleSubTitle(context)
                                          .copyWith(
                                            color: colorScheme.onSurface
                                                .withValues(alpha: 0.6),
                                            fontSize: 13.rW,
                                          ),
                                ),
                                SizedBox(height: 2.rH),
                                Text(
                                  userName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style:
                                      AppTextStyle.textStyleTitleBold(
                                        context,
                                      ).copyWith(
                                        color: colorScheme.onSurface,
                                        fontSize: 17.rW,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 8.rW),

                  // 3️⃣ أيقونة متجر جمالية للانتقال السريع لصفحة المتجر
                  Tooltip(
                    message: l10n.stores,
                    child: Container(
                      height: 46.rH,
                      width: 46.rW,
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.08),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: colorScheme.primary.withValues(alpha: 0.15),
                          width: 1.0,
                        ),
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          BlocProvider.of<FeaturedProductCubit>(
                            context,
                          ).getAllProducts();
                          BlocProvider.of<MainLayoutCubit>(
                            context,
                          ).emitChangePage(1);
                        },
                        icon: Icon(
                          Icons.storefront_rounded,
                          color: colorScheme.primary,
                          size: 22.rW,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
