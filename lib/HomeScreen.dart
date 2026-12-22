import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab05_057/theme_notifier.dart';
import 'package:material_ui/material_ui.dart';

class Homescreen extends ConsumerWidget{
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    final themeMode = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('ระบบบันทึกกิจกรรมนิสิต'),),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              themeMode == ThemeMode.light ? Icons.wb_sunny : Icons.nightlight_round,
              size: 100,
              color: themeMode == ThemeMode.light ? Colors.orange : Colors.blue,
            ),

            const SizedBox(height: 20),
            Text('ขณะนี้ใช้โหมด : ${themeMode == ThemeMode.light ? "กลางวัน" : "กลางคืน"}',
            style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: (){
                ref.read(themeProvider.notifier).toggleTheme();
              }, 
              child: const Text('สลับโหมดธีม'))
          ],
        ),
      ),
    );
  }
}