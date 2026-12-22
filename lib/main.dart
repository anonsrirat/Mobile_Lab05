import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab05_057/HomeScreen.dart';
import 'package:lab05_057/app_theme.dart';
import 'package:lab05_057/theme_notifier.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return MaterialApp(
      title: 'แอปกิจกรรมนิสิต',
      themeMode: themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const Homescreen(),
    );
  }
}

