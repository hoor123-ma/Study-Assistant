import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';
import 'package:study_assistant/features/auth/data/repos/auth/auth_repo.dart';
import 'package:study_assistant/features/auth/data/repos/auth/auth_repo_imp.dart';

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupCubit({required this.authRepo}) : super(SignupInitial());

  final AuthRepo authRepo;

  void signUp(String email, String pass, String name) async {
    emit(SignupLoding());
    final result = await authRepo.signUp(email, pass, name);
    result.fold(
      ifLeft: (e) {
        emit(SignupFailure(errorMesage: e.errorMsg));
      },
      ifRight: (user) {
        emit(SignupSuccess(user: user));
      },
    );
  }
}
