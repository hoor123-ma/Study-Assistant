import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/utils/service_locator.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/features/subjects/data/repos/subject_repo.dart';

part 'addsubject_state.dart';

class AddSubjectCubit extends Cubit<AddSubjectState> {
  AddSubjectCubit({required this.subjectRepo}) : super(AddSubjectInitial());

  final SubjectRepo subjectRepo;

  Future<void> addSubject(SubjectModel subject) async {
    try {
      emit(AddSubjectLoading());
      final result = await subjectRepo.addSubject(subject);
      result.fold(
        ifLeft: (error) {
          emit(AddSubjectFailure(errMessage: error.errorMsg));
        },
        ifRight: (success) async {
          emit(AddSubjectSuccess());
        },
      );
    } catch (e) {
      emit(AddSubjectFailure(errMessage: e.toString()));
    }
  }
}
