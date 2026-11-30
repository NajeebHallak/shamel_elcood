import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/localization/localization_cubit/localization_cubit.dart';
import 'package:al_attrash/core/router/router.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/theme/app_theme.dart';
import 'package:al_attrash/core/utils/server_locator_get_it.dart';
import 'package:al_attrash/features/category/data/repository/category_repo_impl.dart';
import 'package:al_attrash/features/category/presentation/cubit/featured_category/featured_category_cubit.dart';
import 'package:al_attrash/features/favorites/data/repository/favorites_repoImpl.dart';
import 'package:al_attrash/features/favorites/presentation/cubit/favorites/favorites_cubit.dart';
import 'package:al_attrash/features/order/presentation/cubit/cart/cart_cubit.dart';
import 'package:al_attrash/features/product/data/repository/product_repo_impl.dart';
import 'package:al_attrash/features/product/presentation/cubit/featured_product/featured_product_cubit.dart';
import 'package:al_attrash/features/setting/presentation/cubit/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  // 1. ضمان تهيئة محرك فلاتر قبل أي عملية async
  WidgetsFlutterBinding.ensureInitialized();

  // 2. انتظار انتهاء تهيئة SharedPreferences
  await CacheHelper.init();
  serverLacator();
  // ⚡ 1. تهيئة الأبعاد مرة واحدة فقط هنا في البداية
  AppResponsive.init(baseWidth: 375, baseHeight: 812);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<LocalizationCubit>(create: (_) => LocalizationCubit()),
        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
        BlocProvider(
          create: (context) =>
              FeaturedCategoryCubit(getIt.get<CategoryRepoImpl>())
                ..getCategory(),
        ),
        BlocProvider(
          create: (context) =>
              FeaturedProductCubit(getIt.get<ProductRepoImpl>())
                ..getAllProducts(),
        ),
        BlocProvider(
          create: (context) =>
              FavoritesCubit(getIt<FavoritesRepoImpl>())..fetchFavorites(),
        ),
        BlocProvider(create: (context) => CartCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ⚡ جلب الحالات بأسلوب select الأسرع والأخف بدلاً من Rebuild كامل للـ MaterialApp
    final isLight = context.select((ThemeCubit cubit) => cubit.isLight);
    final locale = context.select(
      (LocalizationCubit cubit) => cubit.state.locale,
    );

    return MaterialApp.router(
      routerConfig: router,
      locale: locale,
      debugShowCheckedModeBanner: false,
      title: 'Shamel Elcood',

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isLight ? ThemeMode.light : ThemeMode.dark,

      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
