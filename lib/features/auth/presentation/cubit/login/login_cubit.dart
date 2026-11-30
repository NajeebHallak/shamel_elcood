import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/auth/data/model/login_model.dart';
import 'package:al_attrash/features/auth/domain/repository/auth_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepo authRepo;

  LoginCubit(this.authRepo) : super(LoginInitial());

  Future<void> getLogin({
    required String userName,
    required String password,
  }) async {
    emit(LoginLoading());

    final Either<Failure, LoginModel> result = await authRepo.Login(
      userName: userName,
      password: password,
    );

    result.fold(
      (failure) {
        emit(LoginFailure(failure.errorMassage));
      },
      (loginModel) {
        emit(LoginSuccess("تم تسجيل الدخول بنجاح"));
      },
    );
  }
}
