import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/features/category/presentation/cubit/featured_category/featured_category_cubit.dart';
import 'package:al_attrash/features/category/presentation/widgets/category_bloc_consumer.dart';
import 'package:al_attrash/features/product/presentation/cubit/featured_product/featured_product_cubit.dart';
import 'package:al_attrash/features/product/presentation/widgets/product_bloc_consumer.dart';
import 'package:al_attrash/features/search/presentation/widgets/store_search_section.dart';
import 'package:al_attrash/features/store/presentation/widgets/store_admin_floating_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StorePage extends StatelessWidget {
  const StorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Stack(
      fit: StackFit.expand,
      children: [
        // 1️⃣ المحتوى الرئيسي مع خاصية السحب للتحديث (Pull to Refresh)
        RefreshIndicator(
          color: colorScheme.primary,
          onRefresh: () async {
            await Future.wait([
              BlocProvider.of<FeaturedCategoryCubit>(context).getCategory(),
              BlocProvider.of<FeaturedProductCubit>(context).getAllProducts(),
            ]);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppGap.h10,
                AppGap.h20,
                const StoreSearchSection(),
                AppGap.h32,
                const CategoryBlocConsumer(),
                AppGap.h50,
                const ProductBlocConsumer(),
                AppGap.h50,
              ],
            ),
          ),
        ),

        // 2️⃣ زر إدارة المتجر العائم المتاح لجميع الزوار
        Positioned(
          bottom: 16.rH,
          left: 16.rW,
          child: const StoreAdminFloatingButtonWidget(),
        ),
      ],
    );
  }
}
