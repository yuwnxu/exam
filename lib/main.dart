import 'package:flutter/material.dart';
import 'package:pm03_flutter/pract.dart';
import 'pomodoro.dart';
import 'todo.dart' hide MyApps;
import 'quiz.dart';
import 'game.dart';
import 'calculator.dart';
import 'converter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.pink),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = <String, Widget>{
      'Pomodoro': const MyApps(),
      'Список задач': const TodoPage(),
      'Квиз': const QuizPage(),
      'Крестики-нолики': const GamePage(),
      'Калькулятор': const CalculatorPage(),
      'Конвертер величин': const ConverterPage(),
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Практика ПМ.03')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (var item in pages.entries)
                Card(
                  child: ListTile(
                    title: Text(item.key),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => item.value));
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
