import 'package:hive_flutter/hive_flutter.dart';
import 'package:study_assistant/features/subjects/data/models/task_model.dart';
part 'subject_model.g.dart';

@HiveType(typeId: 1)
class SubjectModel {
  @HiveField(0)
  final String subId;
  @HiveField(1)
  final String uId;
  @HiveField(2)
  final String name;
  @HiveField(3)
  final String emoji;
  @HiveField(4)
  final int colorValue;
  @HiveField(5)
  final List<TaskModel> tasks;
  @HiveField(6)
  final bool isSynced;
  @HiveField(7)
  final bool isPendingUpdated;

  int get totalTasks => tasks.length;

  int get completedTasks => tasks.where((task) => task.isCompleted).length;

  double get progress {
    if (tasks.isEmpty) return 0;

    return completedTasks / totalTasks;
  }

  const SubjectModel({
    required this.name,
    required this.emoji,
    required this.colorValue,
    this.tasks = const [],
    this.subId = "",
    this.uId = "",
    this.isSynced = false,
    this.isPendingUpdated = false,
  });

  Map<String, dynamic> toJson() {
    return {
      "subId": subId,
      "name": name,
      "emoji": emoji,
      "colorValue": colorValue,
      "tasks": tasks.map((task) => task.toJson()).toList(),
      "uId": uId,
      "isSynced": isSynced,
    };
  }

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      name: json["name"],
      emoji: json["emoji"],
      colorValue: json["colorValue"],
      subId: json["subId"],
      tasks: (json["tasks"] as List<dynamic>)
          .map((task) => TaskModel.fromJson(task))
          .toList(),
      uId: json["uId"],
      isSynced: false,
      isPendingUpdated: false,
    );
  }

  SubjectModel copyWith({
    String? name,
    String? subId,
    String? uId,
    String? emoji,
    int? colorValue,
    List<TaskModel>? tasks,
    bool? isSynced,
    bool? isPendingUpdated,
  }) {
    return SubjectModel(
      name: name ?? this.name,
      emoji: emoji ?? this.emoji,
      colorValue: colorValue ?? this.colorValue,
      subId: subId ?? this.subId,
      uId: uId ?? this.uId,
      tasks: tasks ?? this.tasks,
      isSynced: isSynced ?? this.isSynced,
      isPendingUpdated: isPendingUpdated ?? this.isPendingUpdated,
    );
  }
}
