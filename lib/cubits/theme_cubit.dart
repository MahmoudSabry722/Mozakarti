import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final Box _settingsBox = Hive.box('settings');

  ThemeCubit() : super(ThemeMode.light) {
    final isDark = _settingsBox.get('isDark', defaultValue: false) as bool;
    emit(isDark ? ThemeMode.dark : ThemeMode.light);
  }

  void toggleTheme() {
    final isCurrentlyDark = state == ThemeMode.dark;
    _settingsBox.put('isDark', !isCurrentlyDark);
    emit(!isCurrentlyDark ? ThemeMode.dark : ThemeMode.light);
  }
}