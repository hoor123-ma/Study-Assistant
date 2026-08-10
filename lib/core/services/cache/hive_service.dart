import 'package:dart_either/dart_either.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';

class HiveService {
  final Map<String, Box> _boxes = {};
  HiveService();

  static Future<void> init() async {
    await Hive.initFlutter();
  }

  Future<void> openBox(String boxName) async {
    if (!_boxes.containsKey(boxName)) {
      _boxes[boxName] = await Hive.openBox(boxName);
    }
  }

  Box getBox(String boxName) {
    final box = _boxes[boxName];
    if (box == null) {
      throw Exception("Box $boxName is not opened. Call openBox first.");
    }
    return box;
  }

  Future<void> delete(String boxName, String key) async {
    await getBox(boxName).delete(key);
  }

  Object? get(String boxName, String key) {
    return getBox(boxName).get(key);
  }

  Future<void> set(String boxName, String key, dynamic value) async {
    await getBox(boxName).put(key, value);
  }

  List<dynamic> getAll(String boxName) {
    return getBox(boxName).values.toList();
  }
}
