import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String settingsBox = 'settings';
  static const String tasksBox = 'tasks';
  static const String notesBox = 'notes';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(settingsBox);
    await Hive.openBox(tasksBox);
    await Hive.openBox(notesBox);
  }
}