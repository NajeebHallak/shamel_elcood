import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server_elcood.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/utils/user_helper.dart';
import 'package:al_attrash/features/setting/data/model/user_model.dart';
import 'package:al_attrash/features/setting/domain/repository/setting_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class SettingRepoImpl implements SettingRepo {
  final ApiServerElcood apiServer;

  SettingRepoImpl(this.apiServer);

  int _resolveCurrentUserId({int? userId}) {
    if (userId != null && userId > 0) return userId;

    // 1. أولاً: التحقق من كائن المستخدم المخزن في الكاش
    final cached = UserHelper.currentUser;
    if (cached?.id != null && cached!.id! > 0) {
      return cached.id!;
    }

    // 2. ثانياً: استخراج معرّف المستخدم المخزن من الجلسة
    final storedId = CacheHelper.getData(key: Consts.kTheUserId);
    if (storedId != null) {
      final parsed = int.tryParse(storedId.toString());
      if (parsed != null && parsed > 0) return parsed;
    }

    // 3. المعرف الافتراضي
    return 2;
  }

  @override
  Future<Either<Failure, UserModel>> fetchUserProfile({int? userId}) async {
    try {
      final int id = _resolveCurrentUserId(userId: userId);
      final response = await apiServer.get(
        endpoint: 'users/$id',
      );

      final UserModel user = UserModel.fromJson(
        response as Map<String, dynamic>,
      );

      // حفظ كائن المستخدم المتكامل في الكاش ليكون المصدر الموحد
      await UserHelper.saveUser(user);

      return right(user);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> updateUserProfile({
    required UserModel user,
  }) async {
    try {
      final int id = user.id ?? _resolveCurrentUserId();
      final response = await apiServer.put(
        endpoint: 'users/$id',
        body: user.toJson(),
      );

      final UserModel updatedUser = response is Map<String, dynamic>
          ? UserModel.fromJson(response)
          : user;

      // تحديث كائن المستخدم في الكاش فوراً
      await UserHelper.saveUser(updatedUser);

      return right(updatedUser);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteUserProfile({required int userId}) async {
    try {
      await apiServer.delete(
        endpoint: 'users/$userId',
      );

      return right(null);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
