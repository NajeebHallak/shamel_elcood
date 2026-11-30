import 'package:al_attrash/features/setting/data/model/user_model.dart';
import 'package:al_attrash/features/setting/domain/repository/setting_repo.dart';
import 'package:bloc/bloc.dart';

part 'manage_user_state.dart';

class ManageUserCubit extends Cubit<ManageUserState> {
  final SettingRepo settingRepo;

  ManageUserCubit(this.settingRepo) : super(ManageUserInitial());

  Future<void> updateUser(UserModel user) async {
    emit(ManageUserLoading());
    final result = await settingRepo.updateUserProfile(user: user);

    result.fold(
      (failure) {
        if (!isClosed) emit(ManageUserFailure(failure.errorMassage));
      },
      (updatedUser) {
        if (!isClosed) emit(UpdateUserSuccess(updatedUser));
      },
    );
  }

  Future<void> deleteUser(int userId) async {
    emit(ManageUserLoading());
    final result = await settingRepo.deleteUserProfile(userId: userId);

    result.fold(
      (failure) {
        if (!isClosed) emit(ManageUserFailure(failure.errorMassage));
      },
      (_) {
        if (!isClosed) emit(DeleteUserSuccess());
      },
    );
  }
}
