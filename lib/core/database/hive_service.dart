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

  /// توليد ID فريد وآمن ضمن نطاق 32-bit integer للإشعارات و Hive
  static int generateSafeId() {
    final box = Hive.box(settingsBox);
    final int lastId = box.get('last_generated_id', defaultValue: 0) as int;
    final int nextId = (lastId + 1) % 2147483647;
    box.put('last_generated_id', nextId);
    return nextId;
  }
}