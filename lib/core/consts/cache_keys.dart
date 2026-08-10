import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/utils/service_locator.dart';

String themeKey = "theme";
String userBox = "user";
String subjectBox = "subject";
String deletedSubjectsBox = "deletedSubjects";
String pomodoroSessionsBox = "pomodoreSessions";
const currentUserIdKey = "userId";
String get currentUserId =>
    getIt<SharedPreferencesService>().get(currentUserIdKey).toString();
