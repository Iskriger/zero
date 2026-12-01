import 'package:flutter/material.dart';
import 'package:goal_tracker/DBHelper/DBHelper.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = await initDB();
  final dao = NoteDao(db);

  final now = DateTime.now().millisecondsSinceEpoch;
  await dao.insert(Note(title: 'Цель', createdAt: now, updatedAt: now));
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        title: 'Goal Tracker',
          routes: {
            '/': (context) => const HomeScreen(),
          },
        );
      }
      
    
  }

