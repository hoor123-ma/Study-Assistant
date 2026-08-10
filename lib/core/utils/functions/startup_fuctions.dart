import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_assistant/core/consts/collection_consts.dart';
import 'package:study_assistant/core/services/auth_service.dart';
import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/services/firestore_service.dart';
import 'package:study_assistant/core/utils/constants.dart';
import 'package:study_assistant/core/utils/error/app_error.dart';
import 'package:study_assistant/core/utils/service_locator.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';
import 'package:study_assistant/features/auth/data/repos/users/user_repo.dart';
import 'package:study_assistant/features/auth/data/repos/users/user_repo_imp.dart';

Future<void> saveOnBoardingSeen(bool isSeen) {
  return getIt<SharedPreferencesService>().set(onBoardingSeenKey, isSeen);
}

bool getOnBoardingSeen() {
  return getIt<SharedPreferencesService>().get(onBoardingSeenKey) as bool? ??
      false;
}

Future<UserModel?> getLoggedInUser() async {
  final User? user = getIt<AuthService>().auth.currentUser;

  if (user == null) {
    return null;
  }

  final result = await getIt<UserRepo>().getUser(userCollction, user.uid);

  return result.fold(
    ifLeft: (error) => null,

    ifRight: (userModel) => userModel,
  );
}
