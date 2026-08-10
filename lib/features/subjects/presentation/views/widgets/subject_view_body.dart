import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/widgets/custom_app_bar.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/empty_subjects.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/getallsubjects/getallsubjects_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/views/widgets/subject_builder.dart';
import 'package:study_assistant/features/subjects/presentation/views/widgets/subject_item.dart';

class SubjectViewBody extends StatelessWidget {
  const SubjectViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomAppBar(
            title: "Subjects & Tasks",
            subTitel: "Manage your study materials",
          ),

          BlocBuilder<GetAllSubjectsCubit, GetallsubjectsState>(
            builder: (context, state) {
              if (state is GetAllSubjectsSuccess) {
                if (state.subjects.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 20,
                    ),
                    child: Column(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height * .15,
                        ),
                        EmptySubjects(backgroundColor: AppColors.mutedLight),
                      ],
                    ),
                  );
                }
                return SubjectsBuilder(subjects: state.subjects);
              } else if (state is GetAllSubjectsFailure) {
                return Center(child: Text(state.errMessage));
              }
              return Center(child: CircularProgressIndicator());
            },
          ),
        ],
      ),
    );
  }
}
