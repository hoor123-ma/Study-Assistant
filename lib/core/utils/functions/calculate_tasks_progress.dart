import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/features/subjects/data/models/task_model.dart';

double getStudyProgress(List<SubjectModel> subjects) {
  int completedTasks = 0;
  int totalTasks = 0;

  for (SubjectModel subject in subjects) {
    for (TaskModel task in subject.tasks) {
      totalTasks++;

      if (task.isCompleted) {
        completedTasks++;
      }
    }
  }

  if (totalTasks == 0) return 0;

  return completedTasks / totalTasks;
}
