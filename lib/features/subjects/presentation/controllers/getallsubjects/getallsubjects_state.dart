part of 'getallsubjects_cubit.dart';

@immutable
abstract class GetallsubjectsState {}

class GetAllsubjectsInitial extends GetallsubjectsState {}

class GetAllSubjectsLoading extends GetallsubjectsState {}

class GetAllSubjectsFailure extends GetallsubjectsState {
  final String errMessage;

  GetAllSubjectsFailure({required this.errMessage});
}

class GetAllSubjectsSuccess extends GetallsubjectsState {
  final List<SubjectModel> subjects;

  GetAllSubjectsSuccess({required this.subjects});
}
