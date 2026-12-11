import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mozakarti/core/database/hive_service.dart';
import 'core/notifications/notification_service.dart';
import 'core/theme/app_theme.dart';
import 'cubits/theme_cubit.dart';
import 'cubits/locale_cubit.dart';
import 'cubits/tasks_cubit.dart';
import 'cubits/notes_cubit.dart';
import 'localization/app_localizations.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await initializeDateFormatting('ar', null);
    await initializeDateFormatting('en', null);
    await HiveService.init();
  } catch (e, stack) {
    debugPrint('Hive/Date init error: $e\n$stack');
  }

  try {
    await NotificationService().init();
  } catch (e, stack) {
    debugPrint('Notification init error: $e\n$stack');
  }

  runApp(const MozakartiApp());
}

class MozakartiApp extends StatelessWidget {
  const MozakartiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => LocaleCubit()),
        BlocProvider(create: (_) => TasksCubit()),
        BlocProvider(create: (_) => NotesCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return MaterialApp(
                onGenerateTitle: (context) =>
                    AppLocalizations.of(context)?.appTitle ?? 'Mozakarti',
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeMode,
                locale: locale,
                supportedLocales: const [Locale('ar'), Locale('en')],
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                home: const HomeScreen(),
              );
            },
          );
        },
      ),
    );
  }
}