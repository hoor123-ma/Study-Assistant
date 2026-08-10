part of 'signup_cubit.dart';

@immutable
abstract class SignupState {
  const SignupState();
}

class SignupInitial extends SignupState {}

class SignupLoding extends SignupState {}

class SignupFailure extends SignupState {
  final String errorMesage;

  const SignupFailure({required this.errorMesage});
}

class SignupSuccess extends SignupState {
  final UserModel user;

  const SignupSuccess({required this.user});
}
