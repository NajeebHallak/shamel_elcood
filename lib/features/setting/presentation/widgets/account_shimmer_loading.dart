import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/wigets/custom_shimmer.dart';
import 'package:flutter/material.dart';

class AccountShimmerLoading extends StatelessWidget {
  const AccountShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 20.rW, vertical: 16.rH),
      child: CustomShimmer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppGap.h16,

            // 1️⃣ أفتار الحساب
            CustomShimmerContainer(
              width: 90.rW,
              height: 90.rW,
              shape: BoxShape.circle,
            ),
            AppGap.h16,

            // الاسم
            CustomShimmerContainer(
              width: 140.rW,
              height: 18.rH,
              borderRadius: 8.rW,
            ),
            AppGap.h8,

            // الإيميل
            CustomShimmerContainer(
              width: 180.rW,
              height: 14.rH,
              borderRadius: 6.rW,
            ),
            AppGap.h24,

            // بطاقة المعلومات الشخصية
            CustomShimmerContainer(
              width: double.infinity,
              height: 190.rH,
              borderRadius: 16.rW,
            ),
            AppGap.h20,

            // بطاقة العنوان
            CustomShimmerContainer(
              width: double.infinity,
              height: 160.rH,
              borderRadius: 16.rW,
            ),
            AppGap.h32,

            // زر التحديث
            CustomShimmerContainer(
              width: double.infinity,
              height: 48.rH,
              borderRadius: 12.rW,
            ),
            AppGap.h12,

            // زر الحذف
            CustomShimmerContainer(
              width: double.infinity,
              height: 48.rH,
              borderRadius: 12.rW,
            ),
          ],
        ),
      ),
    );
  }
}
