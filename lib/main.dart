import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'core/config/app_theme.dart';
import 'core/database/database_service.dart';
import 'core/services/dummy_data_service.dart';
import 'core/services/quotes_service.dart';
import 'features/main/presentation/pages/main_page.dart';
import 'features/pomodoro/data/datasources/pomodoro_local_datasource.dart';
import 'features/pomodoro/data/repositories/pomodoro_repository_impl.dart';
import 'core/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive database
  await DatabaseService.initialize();
  
  // Initialize Turkish locale for intl package
  await initializeDateFormatting('tr_TR', null);
  
  // Initialize Quotes Service
  await QuotesService.initialize();
  
  // Dummy data seed (eğer veritabanı boşsa)
  final repository = PomodoroRepositoryImpl(PomodoroLocalDataSourceImpl());
  final dummyService = DummyDataService(repository);
  await dummyService.seedDummyDataIfEmpty();

  // Initialize Notification Service
  await NotificationService().initialize();
  await NotificationService().requestPermissions();
  
  runApp(
    const ProviderScope(
      child: PomoduoApp(),
    ),
  );
}

class PomoduoApp extends StatelessWidget {
  const PomoduoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pomoduo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.lightTheme, // Her zaman light theme
      themeMode: ThemeMode.light, // Sistem temasını kullanma, her zaman light
      home: const MainPage(),
    );
  }
}

