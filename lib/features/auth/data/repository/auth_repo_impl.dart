import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/core/services/api_server_elcood.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/services/token_decoder_service.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/auth/data/model/login_model.dart';
import 'package:al_attrash/features/auth/data/model/sign_up_model.dart';
import 'package:al_attrash/features/auth/domain/repository/auth_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiServerElcood apiServer;

  AuthRepoImpl(this.apiServer);

  @override
  Future<Either<Failure, LoginModel>> Login({
    required String userName,
    required String password,
  }) async {
    try {
      final dynamic theData = await apiServer.post(
        endpoint: 'auth/login',
        body: {
          "username": userName,
          "password": password,
        },
      );

      final LoginModel loginModel = LoginModel.fromJson(
        theData is Map<String, dynamic> ? theData : {},
      );

      await CacheHelper.saveData(
        key: Consts.kTheToken,
        value: loginModel.token,
      );

      await CacheHelper.saveData(key: Consts.kNameKye, value: userName);

      // فك التشفير واستخراج بيانات المستخدم إن وُجدت في الـ JWT
      final UserTokenData? userData = TokenDecoderService.decodeToken(
        loginModel.token,
      );

      if (userData != null) {
        if (userData.userId.isNotEmpty) {
          await CacheHelper.saveData(
            key: Consts.kTheUserId,
            value: userData.userId,
          );
        }
        if (userData.email.isNotEmpty) {
          await CacheHelper.saveData(
            key: Consts.kEmailKye,
            value: userData.email,
          );
        }
      }

      return right(loginModel);
    } catch (error) {
      if (error is DioException) {
        return left(ServerFailure.fromDioError(error));
      }
      return left(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> SignUp({
    required SignUpModel signUpModel,
  }) async {
    try {
      final dynamic theData = await apiServer.post(
        endpoint: 'users',
        body: signUpModel.toJson(),
      );

      String userId = '';
      if (theData is Map && theData['id'] != null) {
        userId = theData['id'].toString();
      }

      final String theResult = userId.isNotEmpty
          ? 'تم إنشاء الحساب بنجاح (المعرف: $userId)'
          : 'تم إنشاء الحساب بنجاح';

      return right(theResult);
    } catch (error) {
      if (error is DioException) {
        return left(ServerFailure.fromDioError(error));
      }
      return left(ServerFailure(error.toString()));
    }
  }
}
