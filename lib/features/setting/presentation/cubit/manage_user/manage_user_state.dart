part of 'manage_user_cubit.dart';

abstract class ManageUserState {}

class ManageUserInitial extends ManageUserState {}

class ManageUserLoading extends ManageUserState {}

class UpdateUserSuccess extends ManageUserState {
  final UserModel user;
  UpdateUserSuccess(this.user);
}

class DeleteUserSuccess extends ManageUserState {}

class ManageUserFailure extends ManageUserState {
  final String errorMessage;
  ManageUserFailure(this.errorMessage);
}
