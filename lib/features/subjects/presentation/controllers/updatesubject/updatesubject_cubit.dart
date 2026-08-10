import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/features/subjects/data/repos/subject_repo.dart';

part 'updatesubject_state.dart';

class UpdatesubjectCubit extends Cubit<UpdatesubjectState> {
  final SubjectRepo subjectRepo;
  UpdatesubjectCubit({required this.subjectRepo})
    : super(UpdatesubjectInitial());
  Future<void> updatesubject(SubjectModel subject) async {
    try {
      emit(UpdatesubjectLoading());
      final result = await subjectRepo.updateSubject(subject);
      result.fold(
        ifLeft: (error) {
          emit(UpdatesubjectFailure(errMessage: error.errorMsg));
        },
        ifRight: (success) {
          emit(UpdatesubjectSuccess());
        },
      );
    } catch (e) {
      emit(UpdatesubjectFailure(errMessage: e.toString()));
    }
  }
}
