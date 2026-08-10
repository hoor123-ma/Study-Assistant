import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/features/subjects/data/repos/subject_repo.dart';

part 'deletesubject_state.dart';

class DeletesubjectCubit extends Cubit<DeletesubjectState> {
  DeletesubjectCubit({required this.subjectRepo})
    : super(DeletesubjectInitial());
  final SubjectRepo subjectRepo;
  Future<void> deleteSubject(SubjectModel subject) async {
    try {
      emit(DeleteSubjectLoading());
      final result = await subjectRepo.deleteSubject(subject);
      result.fold(
        ifLeft: (error) {
          emit(DeleteSubjectFailure(errMessage: error.errorMsg));
        },
        ifRight: (success) {
          emit(DeleteSubjectSuccess());
        },
      );
    } catch (e) {
      emit(DeleteSubjectFailure(errMessage: e.toString()));
    }
  }
}
