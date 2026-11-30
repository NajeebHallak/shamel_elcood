import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/server_locator_get_it.dart';
import 'package:al_attrash/features/auth/presentation/screens/forget_password_page.dart';
import 'package:al_attrash/features/auth/presentation/screens/log_in_page.dart';
import 'package:al_attrash/features/auth/presentation/screens/sign_up_page.dart';
import 'package:al_attrash/features/category/data/model/category_model.dart';
import 'package:al_attrash/features/category/data/repository/category_repo_impl.dart';
import 'package:al_attrash/features/category/presentation/cubit/category_details/category_details_cubit.dart';
import 'package:al_attrash/features/category/presentation/cubit/manage_category/manage_category_cubit.dart';
import 'package:al_attrash/features/category/presentation/screens/add_edit_category_page.dart';
import 'package:al_attrash/features/category/presentation/screens/category_details_page.dart';
import 'package:al_attrash/features/main/presentation/screens/main_page.dart';
import 'package:al_attrash/features/order/data/model/order/order_model.dart';
import 'package:al_attrash/features/order/data/repository/orders_repo_impl.dart';
import 'package:al_attrash/features/order/presentation/cubit/get_orders/get_orders_cubit.dart';
import 'package:al_attrash/features/order/presentation/screens/my_orders_page.dart';
import 'package:al_attrash/features/order/presentation/screens/order_details_page.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:al_attrash/features/product/data/repository/product_repo_impl.dart';
import 'package:al_attrash/features/product/presentation/cubit/manage_product/manage_product_cubit.dart';
import 'package:al_attrash/features/product/presentation/cubit/product_details/product_details_cubit.dart';
import 'package:al_attrash/features/product/presentation/screens/add_edit_product_page.dart';
import 'package:al_attrash/features/product/presentation/screens/product_details_page.dart';
import 'package:al_attrash/features/search/data/repository/search_repo_impl.dart';
import 'package:al_attrash/features/search/presentation/cubit/search_product/search_product_cubit.dart';
import 'package:al_attrash/features/search/presentation/screens/search_page.dart';
import 'package:al_attrash/features/setting/data/repository/setting_repo_impl.dart';
import 'package:al_attrash/features/setting/presentation/cubit/manage_user/manage_user_cubit.dart';
import 'package:al_attrash/features/setting/presentation/cubit/user_profile/user_profile_cubit.dart';
import 'package:al_attrash/features/setting/presentation/screens/account_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// دالة فحص التوكن
Future<bool> hasToken() async {
  final String? token = await CacheHelper.getData(key: Consts.kTheToken);
  return token != null && token.isNotEmpty;
}

final router = GoRouter(
  initialLocation: AppPageName.mainPage,

  // 🌟 التوجيه المباشر (Auth Guard)
  redirect: (BuildContext context, GoRouterState state) async {
    final bool isLoggedIn = await hasToken();

    final isLoggingIn =
        state.matchedLocation == AppPageName.logInPage ||
        state.matchedLocation == AppPageName.signUpPage ||
        state.matchedLocation == AppPageName.forgetPasswordPage;

    if (!isLoggedIn && !isLoggingIn) {
      return AppPageName.logInPage;
    }

    if (isLoggedIn && isLoggingIn) {
      return AppPageName.mainPage;
    }

    return null;
  },

  routes: [
    GoRoute(
      path: AppPageName.mainPage,
      builder: (context, state) => const MainPage(),
    ),
    GoRoute(
      path: AppPageName.logInPage,
      builder: (context, state) => const LogInPage(),
    ),
    GoRoute(
      path: AppPageName.signUpPage,
      builder: (context, state) => const SignUpPage(),
    ),
    GoRoute(
      path: AppPageName.forgetPasswordPage,
      builder: (context, state) => const ForgetPasswordPage(),
    ),
    GoRoute(
      path: AppPageName.accountPage,
      builder: (context, state) => MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                UserProfileCubit(getIt<SettingRepoImpl>())..getUserProfile(),
          ),
          BlocProvider(
            create: (context) => ManageUserCubit(getIt<SettingRepoImpl>()),
          ),
        ],
        child: const AccountPage(),
      ),
    ),
    GoRoute(
      path: AppPageName.searchPage,
      builder: (context, state) => BlocProvider(
        create: (context) =>
            SearchProductCubit(getIt<SearchRepoImpl>())
              ..loadAllProductsForSearch(),
        child: const SearchPage(),
      ),
    ),
    GoRoute(
      path: AppPageName.productDetailsPage,
      builder: (context, state) {
        final productId = state.extra as int;

        return BlocProvider(
          create: (context) =>
              ProductDetailsCubit(getIt<ProductRepoImpl>())
                ..fetchProductDetails(productId: productId),
          child: const ProductDetailsPage(),
        );
      },
    ),
    GoRoute(
      path: AppPageName.OrderDetailsPage,
      builder: (context, state) {
        final order = state.extra as OrderModel;
        return OrderDetailsPage(order: order);
      },
    ),
    GoRoute(
      path: AppPageName.MyOrdersPage,
      builder: (context, state) {
        return BlocProvider(
          create: (context) =>
              GetOrdersCubit(getIt.get<OrdersRepoImpl>())..getUserOrders(),
          child: const MyOrdersPage(),
        );
      },
    ),
    GoRoute(
      path: AppPageName.CategoryDetailsPage,
      builder: (context, state) {
        final categoryName = state.extra?.toString() ?? '';
        return BlocProvider(
          create: (context) =>
              CategoryDetailsCubit(getIt.get<CategoryRepoImpl>())
                ..getCategoryDetails(categoryId: categoryName),
          child: const CategoryDetailsPage(),
        );
      },
    ),
    GoRoute(
      path: AppPageName.AddEditCategoryPage,
      builder: (context, state) {
        final category = state.extra as CategoryModel?;
        return BlocProvider(
          create: (context) =>
              ManageCategoryCubit(getIt.get<CategoryRepoImpl>()),
          child: AddEditCategoryPage(categoryModel: category),
        );
      },
    ),
    GoRoute(
      path: AppPageName.addEditProductPath,
      builder: (context, state) {
        final product = state.extra as ProductModel?;
        return BlocProvider(
          create: (context) => ManageProductCubit(getIt.get<ProductRepoImpl>()),
          child: AddEditProductPage(productModel: product),
        );
      },
    ),
  ],
);
