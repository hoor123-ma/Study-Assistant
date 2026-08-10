import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/services/cache/hive_service.dart';
import 'package:study_assistant/core/utils/service_locator.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/features/subjects/data/models/task_model.dart';
import 'package:study_assistant/features/subjects/data/repos/subject_repo.dart';

part 'getallsubjects_state.dart';

class GetAllSubjectsCubit extends Cubit<GetallsubjectsState> {
  GetAllSubjectsCubit({required this.subjectRepo})
    : super(GetAllsubjectsInitial());
  final SubjectRepo subjectRepo;
  Future<void> getAllSubject(String userId) async {
    try {
      emit(GetAllSubjectsLoading());
      final result = await subjectRepo.getSubjects(userId);
      result.fold(
        ifLeft: (error) {
          emit(GetAllSubjectsFailure(errMessage: error.errorMsg));
        },
        ifRight: (success) {
          emit(GetAllSubjectsSuccess(subjects: success));
        },
      );
    } catch (e) {
      emit(GetAllSubjectsFailure(errMessage: e.toString()));
    }
  }
}
