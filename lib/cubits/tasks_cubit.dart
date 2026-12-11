import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/task_model.dart';
import '../core/notifications/notification_service.dart';
import '../localization/app_localizations.dart';
import '../localization/localization_helper.dart';
import 'locale_cubit.dart';

class TasksState {
  final List<TaskModel> allTasks;
  final String selectedCategory; // all, homework, study, exam

  TasksState({
    required this.allTasks,
    this.selectedCategory = TaskCategory.all,
  });

  List<TaskModel> get filteredTasks {
    if (selectedCategory == TaskCategory.all) return allTasks;
    return allTasks.where((t) => t.category == selectedCategory).toList();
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
        .toList()
      ..sort((a, b) {
        if (a.isCompleted != b.isCompleted) {
          return a.isCompleted ? 1 : -1;
        }
        return a.dueDate.compareTo(b.dueDate);
      });

    emit(TasksState(allTasks: tasks, selectedCategory: state.selectedCategory));
  }

  void changeCategory(String category) {
    emit(TasksState(
      allTasks: state.allTasks,
      selectedCategory: TaskCategory.normalize(category),
    ));
  }

  Future<void> _scheduleTaskNotification(TaskModel task) async {
    final langCode = Hive.box('settings')
        .get(LocaleCubit.languageCodeKey, defaultValue: 'ar') as String;
    final l10n = lookupAppLocalizations(Locale(langCode == 'en' ? 'en' : 'ar'));
    final reminderTime =
        task.dueDate.subtract(Duration(minutes: task.remindBeforeMinutes));
    await _notificationService.scheduleTaskNotification(
      id: task.id,
      title: l10n.notificationTitle(
        l10n.categoryLabel(task.category),
        task.title,
      ),
      body: task.description.isNotEmpty
          ? task.description
          : l10n.notificationDefaultBody,
      scheduledTime: reminderTime,
    );
  }

  Future<void> rescheduleNotifications() async {
    for (final task in state.allTasks) {
      await _notificationService.cancelNotification(task.id);
      if (!task.isCompleted) {
        await _scheduleTaskNotification(task);
      }
    }
  }

  Future<void> addOrUpdateTask(TaskModel task) async {
    await _tasksBox.put(task.id.toString(), task.toMap());
    loadTasks();

    await _notificationService.cancelNotification(task.id);

    if (!task.isCompleted) {
      await _scheduleTaskNotification(task);
    }
  }

  Future<void> toggleTaskCompletion(TaskModel task) async {
    final updated = task.copyWith(isCompleted: !task.isCompleted);
    await _tasksBox.put(updated.id.toString(), updated.toMap());
    loadTasks();

    if (updated.isCompleted) {
      await _notificationService.cancelNotification(updated.id);
    } else {
      await _scheduleTaskNotification(updated);
    }
  }

  Future<void> deleteTask(int id) async {
    await _tasksBox.delete(id.toString());
    loadTasks();
    await _notificationService.cancelNotification(id);
  }
}