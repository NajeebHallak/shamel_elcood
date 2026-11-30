import 'package:al_attrash/core/services/api_server_elcood.dart';
import 'package:al_attrash/features/auth/data/repository/auth_repo_impl.dart'
    show AuthRepoImpl;
import 'package:al_attrash/features/category/data/repository/category_repo_impl.dart';
import 'package:al_attrash/features/favorites/data/repository/favorites_repoImpl.dart';
import 'package:al_attrash/features/order/data/repository/orders_repo_impl.dart';
import 'package:al_attrash/features/product/data/repository/product_repo_impl.dart';
import 'package:al_attrash/features/search/data/repository/search_repo_impl.dart';
import 'package:al_attrash/features/setting/data/repository/setting_repo_impl.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void serverLacator() {
  getIt.registerSingleton<ApiServerElcood>(ApiServerElcood(dio: Dio()));
  getIt.registerSingleton<ProductRepoImpl>(
    ProductRepoImpl(getIt.get<ApiServerElcood>()),
  );
  getIt.registerSingleton<CategoryRepoImpl>(
    CategoryRepoImpl(getIt.get<ApiServerElcood>()),
  );
  getIt.registerSingleton<SearchRepoImpl>(
    SearchRepoImpl(getIt.get<ApiServerElcood>()),
  );
  getIt.registerSingleton<AuthRepoImpl>(
    AuthRepoImpl(getIt.get<ApiServerElcood>()),
  );
  getIt.registerSingleton<FavoritesRepoImpl>(
    FavoritesRepoImpl(getIt.get<ApiServerElcood>()),
  );
  getIt.registerSingleton<OrdersRepoImpl>(
    OrdersRepoImpl(getIt.get<ApiServerElcood>()),
  );
  getIt.registerSingleton<SettingRepoImpl>(
    SettingRepoImpl(getIt.get<ApiServerElcood>()),
  );
}
