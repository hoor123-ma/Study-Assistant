import 'package:hive_flutter/hive_flutter.dart';

part 'task_model.g.dart';

@HiveType(typeId: 3)
class TaskModel {
  @HiveField(0)
  final String taskName;

  @HiveField(1)
  final bool isCompleted;

  TaskModel({required this.taskName, required this.isCompleted});

  Map<String, dynamic> toJson() {
    return {"taskName": taskName, "isCompleted": isCompleted};
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      taskName: json["taskName"],
      isCompleted: json["isCompleted"],
    );
  }
  TaskModel copyWith({String? taskName, bool? isCompleted}) {
    return TaskModel(
      taskName: taskName ?? this.taskName,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
