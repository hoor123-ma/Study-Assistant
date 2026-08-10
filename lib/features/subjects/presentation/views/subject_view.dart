import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/utils/service_locator.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/getallsubjects/getallsubjects_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/views/widgets/subject_view_body.dart';

class SubjectView extends StatefulWidget {
  const SubjectView({super.key});

  @override
  State<SubjectView> createState() => _SubjectViewState();
}

class _SubjectViewState extends State<SubjectView> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<GetAllSubjectsCubit>(context).getAllSubject(
      getIt<SharedPreferencesService>().get(currentUserIdKey).toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SubjectViewBody();
  }
}
