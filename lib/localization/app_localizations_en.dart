// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Mozakarti';

  @override
  String get appBarTitle => 'Mozakarti';

  @override
  String get toggleThemeTooltip => 'Toggle theme';

  @override
  String get toggleLanguageTooltip => 'Switch language';

  @override
  String get newTask => 'New Task';

  @override
  String get newNote => 'New Note';

  @override
  String get tasksTab => 'Study Tasks';

  @override
  String get notesTab => 'Notes';

  @override
  String get categoryAll => 'All';

  @override
  String get categoryHomework => 'Homework';

  @override
  String get categoryStudy => 'Study';

  @override
  String get categoryExam => 'Exam';

  @override
  String get noTasksEmpty => 'No tasks yet, add your first task!';

  @override
  String get searchNotesHint => 'Search notes or subjects...';

  @override
  String get noNotesEmpty => 'No study notes yet.';

  @override
  String get addTaskTitle => 'Add New Task';

  @override
  String get editTaskTitle => 'Edit Task';

  @override
  String get taskTitleLabel => 'Task Title';

  @override
  String get taskTitleHint => 'e.g., Solve math exercises p. 45';

  @override
  String get titleRequiredError => 'Please enter a title';

  @override
  String get taskDescriptionLabel => 'Additional Details (Optional)';

  @override
  String get studyCategoryLabel => 'Study Category:';

  @override
  String get dueDateTimeLabel => 'Due Date & Time';

  @override
  String get notificationReminderLabel => 'Notification Reminder';

  @override
  String get reminderAtTime => 'At task time';

  @override
  String get reminder15Min => '15 minutes before';

  @override
  String get reminder1Hour => '1 hour before';

  @override
  String get reminder1Day => '1 day before';

  @override
  String get saveTaskButton => 'Save Task';

  @override
  String get editNoteTitle => 'Edit Note';

  @override
  String get noteTitleLabel => 'Note Title';

  @override
  String get noteTitleHint => 'e.g., Summary of laws of motion';

  @override
  String get subjectLabel => 'Subject';

  @override
  String get subjectArabic => 'Arabic';

  @override
  String get subjectMath => 'Mathematics';

  @override
  String get subjectScience => 'Science';

  @override
  String get subjectEnglish => 'English';

  @override
  String get subjectSocialStudies => 'Social Studies';

  @override
  String get subjectGeneral => 'General';

  @override
  String get noteContentLabel => 'Note Content';

  @override
  String get contentRequiredError => 'Please enter content';

  @override
  String get highlightColorLabel => 'Highlight Color:';

  @override
  String get saveNoteButton => 'Save Note';

  @override
  String notificationTitle(String category, String title) {
    return 'Reminder ($category): $title';
  }

  @override
  String get notificationDefaultBody => 'It\'s time for your study task now!';

  @override
  String get notificationChannelName => 'Study Task Reminders';

  @override
  String get notificationChannelDescription =>
      'Notifications for homework, study sessions, and exams';
}
