import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/features/category/presentation/cubit/featured_category/featured_category_cubit.dart';
import 'package:al_attrash/features/category/presentation/widgets/category_bloc_consumer.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_image.dart';
import 'package:al_attrash/features/home/presentation/widgets/home_sliver_app_bar.dart';
import 'package:al_attrash/features/search/presentation/widgets/store_search_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await BlocProvider.of<FeaturedCategoryCubit>(context).getCategory();
      },
      color: Theme.of(context).colorScheme.primary,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          // 1️⃣ شريط التطبيق العلوي مع التحية وزر المتجر
          const HomeSliverAppBar(),

          // 2️⃣ شريط البحث الموحد والمشترك مع المتجر
          SliverToBoxAdapter(child: AppGap.h12),
          const SliverToBoxAdapter(child: StoreSearchSection()),

          // 3️⃣ بانر العروض المميزة
          SliverToBoxAdapter(child: AppGap.h16),
          const SliverToBoxAdapter(child: HomeImagePage()),

          // 4️⃣ قسم التصنيفات الموحد والمشترك مع المتجر
          SliverToBoxAdapter(child: AppGap.h20),
          const SliverToBoxAdapter(
            child: CategoryBlocConsumer(isHomeMode: true, showHeader: true),
          ),

          // مسافة أمان سفلية لراحة التمرير
          SliverToBoxAdapter(child: AppGap.h50),
        ],
      ),
    );
  }
}
