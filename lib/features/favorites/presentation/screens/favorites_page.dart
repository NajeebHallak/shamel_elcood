import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/core/wigets/custom_shimmer.dart';
import 'package:al_attrash/core/wigets/custom_empty_widget.dart';
import 'package:al_attrash/core/wigets/custom_error_widget.dart';
import 'package:al_attrash/features/favorites/presentation/cubit/favorites/favorites_cubit.dart';
import 'package:al_attrash/features/favorites/presentation/cubit/favorites/favorites_state.dart';
import 'package:al_attrash/features/favorites/presentation/widgets/favorites_app_bar.dart';
import 'package:al_attrash/features/favorites/presentation/widgets/favorites_body.dart';
import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BlocProvider.of<FavoritesCubit>(context).fetchFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        const FavoritesAppBar(),
        BlocConsumer<FavoritesCubit, FavoritesState>(
          listenWhen: (previous, current) {
            // تشغيل الـ listener فقط عند التحول لحالة success/failure جديدة
            return current is FavoriteActionSuccess ||
                current is FavoritesFailure;
          },
          listener: (context, state) {
            // إظهار رسالة ToastHelper عند إضافة أو حذف منتج بنجاح
            if (state is FavoriteActionSuccess) {
              ToastHelper.showSuccess(
                context,
                message: state.message,
                l10n: AppLocalizations.of(context)!,
              );
            } else if (state is FavoritesFailure) {
              ToastHelper.showError(
                context,
                message: state.errMessage,
                l10n: AppLocalizations.of(context)!,
              );
            }
          },
          builder: (context, state) {
            final favoritesCubit = BlocProvider.of<FavoritesCubit>(context);
            final favoriteProducts = favoritesCubit.favoriteProducts;

            // 1. حالة التحميل الأولي
            if (state is FavoritesLoading && favoriteProducts.isEmpty) {
              return const SliverToBoxAdapter(
                child: CustomProductGridShimmer(),
              );
            }

            // 2. حالة الفشل ولم تجلب أي داتا من قبل
            if (state is FavoritesFailure && favoriteProducts.isEmpty) {
              return SliverFillRemaining(
                hasScrollBody: false,
                child: CustomErrorWidget(
                  errorMessage: state.errMessage,
                  onPressed: () {
                    BlocProvider.of<FavoritesCubit>(context).fetchFavorites();
                  },
                ),
              );
            }

            // 3. حالة عدم وجود منتجات مفضلة (القائمة فارغة)
            if (favoriteProducts.isEmpty) {
              return SliverFillRemaining(
                child: CustomEmptyWidget(
                  icon: Icons.favorite_border_rounded,
                  title: 'قائمة المفضلة فارغة 💔',
                  subTitle:
                      'لم تقم بإضافة أي منتجات إلى المفضلة بعد.\nاستكشف المنتجات وأضف ما يعجبك هنا!',
                  iconText: 'استكشف المتجات الان',
                  onPressed: () {
                    BlocProvider.of<MainLayoutCubit>(context).emitChangePage(1);
                  },
                  iconInBotton: Icon(Icons.store),
                ),
              );
              // return FavoriteProductsIsEmpty(colorScheme: colorScheme);
            }

            // 4. حالة وجود منتجات داخل المفضلة
            return FavoritesBody(favoriteProducts: favoriteProducts);
          },
        ),
      ],
    );
  }
}
