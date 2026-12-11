import '../models/task_model.dart';
import 'app_localizations.dart';

extension AppLocalizationsTaskExt on AppLocalizations {
  String categoryLabel(String categoryKey) {
    switch (TaskCategory.normalize(categoryKey)) {
      case TaskCategory.all:
        return categoryAll;
      case TaskCategory.homework:
        return categoryHomework;
      case TaskCategory.study:
        return categoryStudy;
      case TaskCategory.exam:
        return categoryExam;
      default:
        return categoryHomework;
    }
  }
}
