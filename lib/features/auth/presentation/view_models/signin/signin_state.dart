part of 'signin_cubit.dart';

abstract class SigninState {
  const SigninState();
}

class SigninInitial extends SigninState {}

class SigninLoding extends SigninState {}

class SigninFailure extends SigninState {
  final String errorMesage;

  const SigninFailure({required this.errorMesage});
}

class SigninSuccess extends SigninState {
  final UserModel user;

  const SigninSuccess({required this.user});
}
