import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/utils/service_locator.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/features/statistics/presentation/controller/statistics_cubit.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_text_button.dart';
import 'package:study_assistant/core/widgets/custom_text_form_field.dart';
import 'package:study_assistant/features/subjects/data/models/task_model.dart';
import 'package:study_assistant/features/subjects/data/repos/subject_repo_imp.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/deletesubject/deletesubject_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/getallsubjects/getallsubjects_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/updatesubject/updatesubject_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/views/widgets/add_subject_field.dart';
import 'package:study_assistant/features/subjects/presentation/views/widgets/custom_icon_emoji.dart';

class SubjectItem extends StatefulWidget {
  final SubjectModel subject;
  const SubjectItem({super.key, required this.subject});

  @override
  State<SubjectItem> createState() => _SubjectItemState();
}

class _SubjectItemState extends State<SubjectItem> {
  TextEditingController taskController = TextEditingController();
  bool clickOnAddTask = false;

  @override
  Widget build(BuildContext context) {
    SubjectModel subject = widget.subject;
    List<TaskModel> subjectTasks = subject.tasks;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        color: AppColors.cardLight,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
          child: Row(
            children: [
              Expanded(
                child: ExpansionTile(
                  shape: const Border(),
                  collapsedShape: const Border(),
                  leading: CustomIconEmoji(
                    emoji: subject.emoji,
                    backgroundColor: subject.colorValue,
                  ),
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(subject.name),
                      SizedBox(height: 3),
                      Row(
                        children: [
                          Expanded(
                            child: LinearProgressIndicator(
                              value: subject.progress,
                              minHeight: 5,
                              borderRadius: BorderRadius.circular(10),
                              backgroundColor: AppColors.purple200,
                              color: AppColors.purple500,
                            ),
                          ),
                          SizedBox(width: 6),
                          Text(
                            "${(subject.progress * 100).toStringAsFixed(0)}%",
                            style: AppStyles.greySubTitle1,
                          ),
                        ],
                      ),
                    ],
                  ),
                  children: [
                    ...subjectTasks.map(
                      (task) => buildTaskItem(task, context, subject),
                    ),
                    clickOnAddTask
                        ? AddTaskField(
                            controller: taskController,
                            onAddPressed: () async {
                              if (taskController.text.trim().isNotEmpty) {
                                List<TaskModel> tasks = [];

                                setState(() {
                                  tasks = List.from(subject.tasks);

                                  tasks.add(
                                    TaskModel(
                                      taskName: taskController.text.trim(),
                                      isCompleted: false,
                                    ),
                                  );
                                  taskController.clear();
                                  clickOnAddTask = false;
                                });

                                SubjectModel updatedSubject = subject.copyWith(
                                  tasks: tasks,
                                  isPendingUpdated: true,
                                );

                                context
                                    .read<UpdatesubjectCubit>()
                                    .updatesubject(updatedSubject);
                                context.read<StatisticsCubit>().getStatistics();
                                context
                                    .read<GetAllSubjectsCubit>()
                                    .getAllSubject(currentUserId);
                              }
                            },
                            onCancelPressed: () {
                              setState(() {
                                clickOnAddTask = false;
                              });
                            },
                          )
                        : CustomTextButton(
                            text: "+ Add task",
                            color: AppColors.purple500,
                            onPressed: () {
                              setState(() {
                                clickOnAddTask = true;
                              });
                            },
                          ),
                  ],
                ),
              ),
              Container(
                width: 1,
                height: 50,
                decoration: BoxDecoration(color: Colors.grey.shade300),
              ),
              IconButton(
                onPressed: () {
                  buildDeleteBottomSheet(context, subject);
                },
                icon: Icon(Icons.delete_outline),
                iconSize: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  ListTile buildTaskItem(
    TaskModel task,
    BuildContext context,
    SubjectModel subject,
  ) {
    return ListTile(
      leading: Checkbox(
        value: task.isCompleted,
        onChanged: (value) {
          setState(() {
            final updatedTasks = subject.tasks.map((t) {
              if (t == task) {
                return t.copyWith(isCompleted: value!);
              } else {
                return t;
              }
            }).toList();
            SubjectModel updatedSubject = subject.copyWith(tasks: updatedTasks);
            context.read<UpdatesubjectCubit>().updatesubject(updatedSubject);
          });
          BlocProvider.of<GetAllSubjectsCubit>(
            context,
          ).getAllSubject(currentUserId);
          context.read<StatisticsCubit>().getStatistics();
        },
      ),
      title: Text(
        task.taskName,
        style: TextStyle(
          decoration: task.isCompleted
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),
    );
  }

  Future<dynamic> buildDeleteBottomSheet(
    BuildContext context,
    SubjectModel subject,
  ) {
    return showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: AppColors.backgroundLight,
      context: context,
      builder: (context) {
        return BlocListener<DeletesubjectCubit, DeletesubjectState>(
          listener: (context, state) {
            if (state is DeleteSubjectSuccess) {
              context.read<GetAllSubjectsCubit>().getAllSubject(
                getIt<SharedPreferencesService>()
                    .get(currentUserIdKey)
                    .toString(),
              );

              context.read<StatisticsCubit>().getStatistics();

              context.pop();
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 10),
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  CustomIcon(
                    onTap: () {},
                    icon: Icons.report_problem_rounded,
                    backgroundColor: Colors.red.shade100,
                    iconColor: Colors.red,
                    size: 40,
                  ),
                  SizedBox(height: 20),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          CustomIconEmoji(
                            emoji: subject.emoji,
                            backgroundColor: subject.colorValue,
                          ),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(subject.name, style: AppStyles.blackTitle3),
                              Text(
                                "${subject.totalTasks} tasks will be removed",
                                style: AppStyles.greySubTitle2,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  Text("Delete subject?", style: AppStyles.blackTitle3),
                  Text(
                    "This will permanently delete ${subject.name.toUpperCase()} and all its tasks.",
                    style: AppStyles.greySubTitle1,
                    textAlign: TextAlign.center,
                  ),
                  Center(
                    child: Text(
                      " This action cannot be undone",
                      style: AppStyles.greySubTitle1,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey, width: 0.5),
                          ),
                          child: CustomButton(
                            text: "Cancel",
                            backgroundColor: Colors.white,
                            textColor: Colors.black,
                            onPressed: context.pop,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: CustomButton(
                          onPressed: () async {
                            BlocProvider.of<DeletesubjectCubit>(
                              context,
                            ).deleteSubject(subject);
                          },
                          text: "Delete",
                          backgroundColor: Colors.redAccent,
                          textColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
