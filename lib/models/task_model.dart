class TaskCategory {
  static const String all = 'all';
  static const String homework = 'homework';
  static const String study = 'study';
  static const String exam = 'exam';

  static const List<String> filterKeys = [all, homework, study, exam];
  static const List<String> taskKeys = [homework, study, exam];

  static String normalize(String raw) {
    switch (raw) {
      case 'الكل':
      case all:
        return all;
      case 'واجب':
      case homework:
        return homework;
      case 'مذاكرة':
      case study:
        return study;
      case 'امتحان':
      case exam:
        return exam;
      default:
        return homework;
    }
  }
}

class TaskModel {
  final int id;
  final String title;
  final String description;
  final DateTime dueDate;
  final String category; // homework, study, exam
  final int remindBeforeMinutes; // 0، 15، 60، 1440
  final bool isCompleted;

  TaskModel({
    required this.id,
    required this.title,
    this.description = '',
    required this.dueDate,
    required this.category,
    this.remindBeforeMinutes = 0,
    this.isCompleted = false,
  });

  TaskModel copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? dueDate,
    String? category,
    int? remindBeforeMinutes,
    bool? isCompleted,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      category: category ?? this.category,
      remindBeforeMinutes: remindBeforeMinutes ?? this.remindBeforeMinutes,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dueDate': dueDate.toIso8601String(),
      'category': category,
      'remindBeforeMinutes': remindBeforeMinutes,
      'isCompleted': isCompleted,
    };
  }

  factory TaskModel.fromMap(Map<dynamic, dynamic> map) {
    return TaskModel(
      id: map['id'] as int,
      title: map['title'] as String,
      description: map['description'] as String? ?? '',
      dueDate: DateTime.parse(map['dueDate'] as String),
      category: TaskCategory.normalize(
        map['category'] as String? ?? TaskCategory.homework,
      ),
      remindBeforeMinutes: map['remindBeforeMinutes'] as int? ?? 0,
      isCompleted: map['isCompleted'] as bool? ?? false,
    );
  }
}