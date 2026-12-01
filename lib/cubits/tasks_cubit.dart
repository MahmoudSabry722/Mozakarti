import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/task_model.dart';
import '../core/notifications/notification_service.dart';

class TasksState {
  final List<TaskModel> allTasks;
  final String selectedCategory; // الكل، واجب، مذاكرة، امتحان

  TasksState({required this.allTasks, this.selectedCategory = 'الكل'});

  List<TaskModel> get filteredTasks {
    final list = selectedCategory == 'الكل'
        ? List<TaskModel>.from(allTasks)
        : allTasks.where((t) => t.category == selectedCategory).toList();
    // ترتيب المهام: غير المكتملة أولاً ثم حسب أقرب موعد
    list.sort((a, b) {
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? 1 : -1;
      }
      return a.dueDate.compareTo(b.dueDate);
    });
    return list;
  }
}

class TasksCubit extends Cubit<TasksState> {
  final Box _tasksBox = Hive.box('tasks');
  final NotificationService _notificationService = NotificationService();

  TasksCubit() : super(TasksState(allTasks: [])) {
    loadTasks();
  }

  void loadTasks() {
    final tasks = _tasksBox.values
        .map((e) => TaskModel.fromMap(Map<dynamic, dynamic>.from(e)))
        .toList();
    emit(TasksState(allTasks: tasks, selectedCategory: state.selectedCategory));
  }

  void changeCategory(String category) {
    emit(TasksState(allTasks: state.allTasks, selectedCategory: category));
  }

  Future<void> addOrUpdateTask(TaskModel task) async {
    await _tasksBox.put(task.id.toString(), task.toMap());
    loadTasks(); // تحديث الواجهة فوراً

    await _notificationService.cancelNotification(task.id);

    if (!task.isCompleted) {
      final reminderTime =
      task.dueDate.subtract(Duration(minutes: task.remindBeforeMinutes));
      await _notificationService.scheduleTaskNotification(
        id: task.id,
        title: 'تذكير (${task.category}): ${task.title}',
        body: task.description.isNotEmpty
            ? task.description
            : 'حان موعد المهمة الدراسية الآن!',
        scheduledTime: reminderTime,
      );
    }
  }

  Future<void> toggleTaskCompletion(TaskModel task) async {
    final updated = task.copyWith(isCompleted: !task.isCompleted);
    await _tasksBox.put(updated.id.toString(), updated.toMap());
    loadTasks(); // تحديث الواجهة فوراً

    if (updated.isCompleted) {
      await _notificationService.cancelNotification(updated.id);
    } else {
      final reminderTime = updated.dueDate
          .subtract(Duration(minutes: updated.remindBeforeMinutes));
      await _notificationService.scheduleTaskNotification(
        id: updated.id,
        title: 'تذكير (${updated.category}): ${updated.title}',
        body: updated.description.isNotEmpty
            ? updated.description
            : 'حان موعد المهمة الدراسية الآن!',
        scheduledTime: reminderTime,
      );
    }
  }

  Future<void> deleteTask(int id) async {
    await _tasksBox.delete(id.toString());
    loadTasks();
    await _notificationService.cancelNotification(id);
  }
}