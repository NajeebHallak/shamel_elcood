import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/setting/data/model/user_model.dart';
import 'package:dartz/dartz.dart';

abstract class SettingRepo {
  Future<Either<Failure, UserModel>> fetchUserProfile({int? userId});
  Future<Either<Failure, UserModel>> updateUserProfile({required UserModel user});
  Future<Either<Failure, void>> deleteUserProfile({required int userId});
}
