import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LocaleCubit extends Cubit<Locale> {
  static const String languageCodeKey = 'languageCode';
  final Box _settingsBox = Hive.box('settings');

  LocaleCubit() : super(const Locale('ar')) {
    final savedCode =
        _settingsBox.get(languageCodeKey, defaultValue: 'ar') as String?;
    final normalizedCode = savedCode == 'en' ? 'en' : 'ar';
    emit(Locale(normalizedCode));
  }

  void toggleLocale() {
    final nextCode = state.languageCode == 'ar' ? 'en' : 'ar';
    _settingsBox.put(languageCodeKey, nextCode);
    emit(Locale(nextCode));
  }
}
