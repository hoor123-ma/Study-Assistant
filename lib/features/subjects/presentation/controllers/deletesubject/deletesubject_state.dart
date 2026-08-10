part of 'deletesubject_cubit.dart';

@immutable
abstract class DeletesubjectState {}

class DeletesubjectInitial extends DeletesubjectState {}

class DeleteSubjectLoading extends DeletesubjectState {}

class DeleteSubjectFailure extends DeletesubjectState {
  final String errMessage;

  DeleteSubjectFailure({required this.errMessage});
}

class DeleteSubjectSuccess extends DeletesubjectState {}
