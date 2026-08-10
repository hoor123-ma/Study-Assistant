import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/features/statistics/presentation/controller/statistics_cubit.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/deletesubject/deletesubject_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/getallsubjects/getallsubjects_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/updatesubject/updatesubject_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/views/widgets/subject_item.dart';

class SubjectsBuilder extends StatelessWidget {
  final List<SubjectModel> subjects;
  const SubjectsBuilder({super.key, required this.subjects});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        return SubjectItem(subject: subjects[index]);
      },
    );
  }
}
