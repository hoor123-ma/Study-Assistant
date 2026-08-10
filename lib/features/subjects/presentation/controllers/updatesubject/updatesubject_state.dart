part of 'updatesubject_cubit.dart';

@immutable
abstract class UpdatesubjectState {}

class UpdatesubjectInitial extends UpdatesubjectState {}

class UpdatesubjectLoading extends UpdatesubjectState {}

class UpdatesubjectFailure extends UpdatesubjectState {
  final String errMessage;

  UpdatesubjectFailure({required this.errMessage});
}

class UpdatesubjectSuccess extends UpdatesubjectState {}
