import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';
import 'package:study_assistant/features/auth/data/repos/auth/auth_repo.dart';

part 'reset_pass_state.dart';

class ResetPassCubit extends Cubit<ResetPassState> {
  final AuthRepo _authRepo;
  ResetPassCubit({required AuthRepo authRepo})
    : _authRepo = authRepo,
      super(ResetPassInitial());

  Future<void> resetPass(String email) async {
    emit(ResetPassLoading());
    final result = await _authRepo.resetPassword(email);
    result.fold(
      ifLeft: (failure) {
        emit(ResetPassFailure(errMess: failure.errorMsg));
      },
      ifRight: (succes) {
        emit(ResetPassSuccess());
      },
    );
  }
}
