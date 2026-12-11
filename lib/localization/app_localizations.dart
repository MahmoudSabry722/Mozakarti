import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'مذكراتي'**
  String get appTitle;

  /// No description provided for @appBarTitle.
  ///
  /// In ar, this message translates to:
  /// **'مذكراتي'**
  String get appBarTitle;

  /// No description provided for @toggleThemeTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تبديل الوضع الليلي'**
  String get toggleThemeTooltip;

  /// No description provided for @toggleLanguageTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تغيير اللغة'**
  String get toggleLanguageTooltip;

  /// No description provided for @newTask.
  ///
  /// In ar, this message translates to:
  /// **'مهمة جديدة'**
  String get newTask;

  /// No description provided for @newNote.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة جديدة'**
  String get newNote;

  /// No description provided for @tasksTab.
  ///
  /// In ar, this message translates to:
  /// **'المهام الدراسية'**
  String get tasksTab;

  /// No description provided for @notesTab.
  ///
  /// In ar, this message translates to:
  /// **'الملاحظات'**
  String get notesTab;

  /// No description provided for @categoryAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get categoryAll;

  /// No description provided for @categoryHomework.
  ///
  /// In ar, this message translates to:
  /// **'واجب'**
  String get categoryHomework;

  /// No description provided for @categoryStudy.
  ///
  /// In ar, this message translates to:
  /// **'مذاكرة'**
  String get categoryStudy;

  /// No description provided for @categoryExam.
  ///
  /// In ar, this message translates to:
  /// **'امتحان '**
  String get categoryExam;

  /// No description provided for @noTasksEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مهام حالياً، أضف مهمتك الأولى!'**
  String get noTasksEmpty;

  /// No description provided for @searchNotesHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في الملاحظات أو المواد الدراسية...'**
  String get searchNotesHint;

  /// No description provided for @noNotesEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد ملاحظات دراسية بعد.'**
  String get noNotesEmpty;

  /// No description provided for @addTaskTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة مهمة جديدة'**
  String get addTaskTitle;

  /// No description provided for @editTaskTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل المهمة'**
  String get editTaskTitle;

  /// No description provided for @taskTitleLabel.
  ///
  /// In ar, this message translates to:
  /// **'عنوان المهمة'**
  String get taskTitleLabel;

  /// No description provided for @taskTitleHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: حل تمارين الرياضيات ص 45'**
  String get taskTitleHint;

  /// No description provided for @titleRequiredError.
  ///
  /// In ar, this message translates to:
  /// **'يرجى كتابة العنوان'**
  String get titleRequiredError;

  /// No description provided for @taskDescriptionLabel.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل إضافية (اختياري)'**
  String get taskDescriptionLabel;

  /// No description provided for @studyCategoryLabel.
  ///
  /// In ar, this message translates to:
  /// **'التصنيف الدراسي:'**
  String get studyCategoryLabel;

  /// No description provided for @dueDateTimeLabel.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ ووقت الاستحقاق'**
  String get dueDateTimeLabel;

  /// No description provided for @notificationReminderLabel.
  ///
  /// In ar, this message translates to:
  /// **'التذكير بالإشعار'**
  String get notificationReminderLabel;

  /// No description provided for @reminderAtTime.
  ///
  /// In ar, this message translates to:
  /// **'في نفس موعد المهمة'**
  String get reminderAtTime;

  /// No description provided for @reminder15Min.
  ///
  /// In ar, this message translates to:
  /// **'قبل الموعد بـ 15 دقيقة'**
  String get reminder15Min;

  /// No description provided for @reminder1Hour.
  ///
  /// In ar, this message translates to:
  /// **'قبل الموعد بساعة'**
  String get reminder1Hour;

  /// No description provided for @reminder1Day.
  ///
  /// In ar, this message translates to:
  /// **'قبل الموعد بيوم كامل'**
  String get reminder1Day;

  /// No description provided for @saveTaskButton.
  ///
  /// In ar, this message translates to:
  /// **'حفظ المهمة'**
  String get saveTaskButton;

  /// No description provided for @editNoteTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الملاحظة'**
  String get editNoteTitle;

  /// No description provided for @noteTitleLabel.
  ///
  /// In ar, this message translates to:
  /// **'عنوان الملاحظة'**
  String get noteTitleLabel;

  /// No description provided for @noteTitleHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: ملخص قوانين الحركة'**
  String get noteTitleHint;

  /// No description provided for @subjectLabel.
  ///
  /// In ar, this message translates to:
  /// **'المادة الدراسية'**
  String get subjectLabel;

  /// No description provided for @subjectArabic.
  ///
  /// In ar, this message translates to:
  /// **'اللغة العربية'**
  String get subjectArabic;

  /// No description provided for @subjectMath.
  ///
  /// In ar, this message translates to:
  /// **'الرياضيات'**
  String get subjectMath;

  /// No description provided for @subjectScience.
  ///
  /// In ar, this message translates to:
  /// **'العلوم'**
  String get subjectScience;

  /// No description provided for @subjectEnglish.
  ///
  /// In ar, this message translates to:
  /// **'اللغة الإنجليزية'**
  String get subjectEnglish;

  /// No description provided for @subjectSocialStudies.
  ///
  /// In ar, this message translates to:
  /// **'الدراسات'**
  String get subjectSocialStudies;

  /// No description provided for @subjectGeneral.
  ///
  /// In ar, this message translates to:
  /// **'عام'**
  String get subjectGeneral;

  /// No description provided for @noteContentLabel.
  ///
  /// In ar, this message translates to:
  /// **'محتوى الملاحظة'**
  String get noteContentLabel;

  /// No description provided for @contentRequiredError.
  ///
  /// In ar, this message translates to:
  /// **'يرجى كتابة المحتوى'**
  String get contentRequiredError;

  /// No description provided for @highlightColorLabel.
  ///
  /// In ar, this message translates to:
  /// **'لون التمييز:'**
  String get highlightColorLabel;

  /// No description provided for @saveNoteButton.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الملاحظة'**
  String get saveNoteButton;

  /// No description provided for @notificationTitle.
  ///
  /// In ar, this message translates to:
  /// **'تذكير ({category}): {title}'**
  String notificationTitle(String category, String title);

  /// No description provided for @notificationDefaultBody.
  ///
  /// In ar, this message translates to:
  /// **'حان موعد المهمة الدراسية الآن!'**
  String get notificationDefaultBody;

  /// No description provided for @notificationChannelName.
  ///
  /// In ar, this message translates to:
  /// **'تذكير المهام الدراسية'**
  String get notificationChannelName;

  /// No description provided for @notificationChannelDescription.
  ///
  /// In ar, this message translates to:
  /// **'إشعارات مواعيد الواجبات والمذاكرة والامتحانات'**
  String get notificationChannelDescription;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
