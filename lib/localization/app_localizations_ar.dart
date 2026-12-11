// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مذكراتي';

  @override
  String get appBarTitle => 'مذكراتي';

  @override
  String get toggleThemeTooltip => 'تبديل الوضع الليلي';

  @override
  String get toggleLanguageTooltip => 'تغيير اللغة';

  @override
  String get newTask => 'مهمة جديدة';

  @override
  String get newNote => 'ملاحظة جديدة';

  @override
  String get tasksTab => 'المهام الدراسية';

  @override
  String get notesTab => 'الملاحظات';

  @override
  String get categoryAll => 'الكل';

  @override
  String get categoryHomework => 'واجب';

  @override
  String get categoryStudy => 'مذاكرة';

  @override
  String get categoryExam => 'امتحان ';

  @override
  String get noTasksEmpty => 'لا توجد مهام حالياً، أضف مهمتك الأولى!';

  @override
  String get searchNotesHint => 'ابحث في الملاحظات أو المواد الدراسية...';

  @override
  String get noNotesEmpty => 'لا توجد ملاحظات دراسية بعد.';

  @override
  String get addTaskTitle => 'إضافة مهمة جديدة';

  @override
  String get editTaskTitle => 'تعديل المهمة';

  @override
  String get taskTitleLabel => 'عنوان المهمة';

  @override
  String get taskTitleHint => 'مثال: حل تمارين الرياضيات ص 45';

  @override
  String get titleRequiredError => 'يرجى كتابة العنوان';

  @override
  String get taskDescriptionLabel => 'تفاصيل إضافية (اختياري)';

  @override
  String get studyCategoryLabel => 'التصنيف الدراسي:';

  @override
  String get dueDateTimeLabel => 'تاريخ ووقت الاستحقاق';

  @override
  String get notificationReminderLabel => 'التذكير بالإشعار';

  @override
  String get reminderAtTime => 'في نفس موعد المهمة';

  @override
  String get reminder15Min => 'قبل الموعد بـ 15 دقيقة';

  @override
  String get reminder1Hour => 'قبل الموعد بساعة';

  @override
  String get reminder1Day => 'قبل الموعد بيوم كامل';

  @override
  String get saveTaskButton => 'حفظ المهمة';

  @override
  String get editNoteTitle => 'تعديل الملاحظة';

  @override
  String get noteTitleLabel => 'عنوان الملاحظة';

  @override
  String get noteTitleHint => 'مثال: ملخص قوانين الحركة';

  @override
  String get subjectLabel => 'المادة الدراسية';

  @override
  String get subjectArabic => 'اللغة العربية';

  @override
  String get subjectMath => 'الرياضيات';

  @override
  String get subjectScience => 'العلوم';

  @override
  String get subjectEnglish => 'اللغة الإنجليزية';

  @override
  String get subjectSocialStudies => 'الدراسات';

  @override
  String get subjectGeneral => 'عام';

  @override
  String get noteContentLabel => 'محتوى الملاحظة';

  @override
  String get contentRequiredError => 'يرجى كتابة المحتوى';

  @override
  String get highlightColorLabel => 'لون التمييز:';

  @override
  String get saveNoteButton => 'حفظ الملاحظة';

  @override
  String notificationTitle(String category, String title) {
    return 'تذكير ($category): $title';
  }

  @override
  String get notificationDefaultBody => 'حان موعد المهمة الدراسية الآن!';

  @override
  String get notificationChannelName => 'تذكير المهام الدراسية';

  @override
  String get notificationChannelDescription =>
      'إشعارات مواعيد الواجبات والمذاكرة والامتحانات';
}
