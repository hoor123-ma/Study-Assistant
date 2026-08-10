// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'addsubject_cubit.dart';

@immutable
abstract class AddSubjectState {}

class AddSubjectInitial extends AddSubjectState {}

class AddSubjectLoading extends AddSubjectState {}

class AddSubjectFailure extends AddSubjectState {
  final String errMessage;
  AddSubjectFailure({required this.errMessage});
}

class AddSubjectSuccess extends AddSubjectState {}
