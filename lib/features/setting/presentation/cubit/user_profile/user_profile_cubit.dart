import 'package:al_attrash/features/setting/data/model/user_model.dart';
import 'package:al_attrash/features/setting/domain/repository/setting_repo.dart';
import 'package:bloc/bloc.dart';

part 'user_profile_state.dart';

class UserProfileCubit extends Cubit<UserProfileState> {
  final SettingRepo settingRepo;

  UserProfileCubit(this.settingRepo) : super(UserProfileInitial());

  Future<void> getUserProfile({int? userId}) async {
    emit(UserProfileLoading());
    var result = await settingRepo.fetchUserProfile(userId: userId);

    result.fold(
      (failure) {
        if (!isClosed) emit(UserProfileFailure(failure.errorMassage));
      },
      (user) {
        if (!isClosed) emit(UserProfileSuccess(user));
      },
    );
  }
}
