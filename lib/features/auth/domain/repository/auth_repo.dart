import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/auth/data/model/login_model.dart';
import 'package:al_attrash/features/auth/data/model/sign_up_model.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepo {
  Future<Either<Failure, String>> SignUp({required SignUpModel signUpModel});
  Future<Either<Failure, LoginModel>> Login({
    required String userName,
    required String password,
  });
}
