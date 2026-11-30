import 'package:al_attrash/core/wigets/custom_error_widget.dart';
import 'package:al_attrash/features/setting/presentation/cubit/user_profile/user_profile_cubit.dart';
import 'package:al_attrash/features/setting/presentation/widgets/account_body.dart';
import 'package:al_attrash/features/setting/presentation/widgets/account_shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocBuilderAccount extends StatelessWidget {
  const BlocBuilderAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserProfileCubit, UserProfileState>(
      builder: (context, state) {
        if (state is UserProfileLoading) {
          // 1️⃣ حالة التحميل: الشيمر الموحد من Core
          return const AccountShimmerLoading();
        } else if (state is UserProfileFailure) {
          // 2️⃣ حالة الخطأ: ويدجت الخطأ وزر إعادة المحاولة الموحد من Core
          return CustomErrorWidget(
            errorMessage: state.errorMessage,
            onPressed: () {
              BlocProvider.of<UserProfileCubit>(context).getUserProfile();
            },
          );
        } else if (state is UserProfileSuccess) {
          // 3️⃣ حالة النجاح: سطر واحد فقط يستدعي ودجت العرض
          return AccountBody(user: state.user);
        }

        return const SizedBox.shrink();
      },
    );
  }
}
