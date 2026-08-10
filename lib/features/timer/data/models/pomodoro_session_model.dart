import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
part 'pomodoro_session_model.g.dart';

@HiveType(typeId: 4)
class PomodoroSessionModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime completedAt;

  @HiveField(2)
  final bool isSynced;
  @HiveField(3)
  final String uId;

  const PomodoroSessionModel({
    required this.id,
    required this.completedAt,
    required this.isSynced,
    required this.uId,
  });

  factory PomodoroSessionModel.fromJson(Map<String, dynamic> map) {
    return PomodoroSessionModel(
      id: map['id'] as String,
      completedAt: (map['completedAt'] as Timestamp).toDate(),
      isSynced: map['isSynced'] as bool,
      uId: map["uId"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'completedAt': Timestamp.fromDate(completedAt),
      'isSynced': isSynced,
      "uId": uId,
    };
  }

  PomodoroSessionModel copyWith({
    String? id,
    DateTime? completedAt,
    bool? isSynced,
  }) {
    return PomodoroSessionModel(
      id: id ?? this.id,
      completedAt: completedAt ?? this.completedAt,
      isSynced: isSynced ?? this.isSynced,
      uId: uId,
    );
  }
}
