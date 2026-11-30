import 'package:al_attrash/core/errors/failure.dart';
import 'package:al_attrash/features/auth/data/model/sign_up_model.dart';
import 'package:al_attrash/features/auth/domain/repository/auth_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final AuthRepo authRepo;

  SignUpCubit(this.authRepo) : super(SignUpInitial());

  Future<void> getSignUp(SignUpModel signModel) async {
    emit(SignUpLoading());

    final Either<Failure, String> result = await authRepo.SignUp(
      signUpModel: signModel,
    );

    result.fold(
      (failure) {
        emit(SignUpFailure(failure.errorMassage));
      },
      (successMessage) {
        emit(SignUpSuccess(successMessage));
      },
    );
  }
}
