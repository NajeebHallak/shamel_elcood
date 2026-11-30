part of 'user_profile_cubit.dart';

abstract class UserProfileState {}

class UserProfileInitial extends UserProfileState {}

class UserProfileLoading extends UserProfileState {}

class UserProfileSuccess extends UserProfileState {
  final UserModel user;
  UserProfileSuccess(this.user);
}

class UserProfileFailure extends UserProfileState {
  final String errorMessage;
  UserProfileFailure(this.errorMessage);
}
