import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/utils/service_locator.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';
import 'package:study_assistant/features/auth/data/repos/auth/auth_repo.dart';
import 'package:study_assistant/features/auth/data/repos/auth/auth_repo_imp.dart';

part 'signin_state.dart';

class SigninCubit extends Cubit<SigninState> {
  SigninCubit({required this.authRepo}) : super(SigninInitial());
  final AuthRepo authRepo;

  void signIn(String email, String pass) async {
    emit(SigninLoding());
    final result = await authRepo.signIn(email, pass);
    result.fold(
      ifLeft: (e) {
        emit(SigninFailure(errorMesage: e.errorMsg));
      },
      ifRight: (user) async {
        await getIt<SharedPreferencesService>().set(currentUserIdKey, user.uid);
        print(getIt<SharedPreferencesService>().get(currentUserIdKey));
        emit(SigninSuccess(user: user));
      },
    );
  }
}
