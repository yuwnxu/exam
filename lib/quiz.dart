import 'package:flutter/material.dart';
import 'package:vize/vize.dart';

void main() {
  runApp(QuizPage());
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<String> questions = [
    'Столица России?',
    'Сколько будет 2 + 2?',
    'Какой язык используется во Flutter?',
  ];

  List<List<String>> answers = [
    ['Москва', 'Сочи', 'Казань', 'Сургут'],
    ['2', '3', '4', '5'],
    ['Python', 'Java', 'C++', 'Dart'],
  ];

  List<int> correct = [0, 2, 3];

  int index = 0;
  int score = 0;

  void check(int answer) {
    setState(() {
      if (answer == correct[index]) {
        score++;
      }

      index++;
    });
  }

  void reset() {
    setState(() {
      index = 0;
      score = 0;
    });
  }

  Widget button(String text, int answer) {
    return GestureDetector(
      onTap: () {
        check(answer);
      },
      child: Container(
        margin: pa(5),
        height: 50.fh,
        decoration: BoxDecoration(
          color: Colors.deepPurple,
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18.fh,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Vize.init(context, figmaHeight: 852, figmaWidth: 393);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: pa(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (index < questions.length) ...[
                Text(
                  'Вопрос ${index + 1} из ${questions.length}',
                ),
                SizedBox(height: 20.fh),
                Text(
                  questions[index],
                  style: TextStyle(
                    fontSize: 24.fh,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20.fh),
                button(answers[index][0], 0),
                button(answers[index][1], 1),
                button(answers[index][2], 2),
                button(answers[index][3], 3),
              ] else ...[
                Text(
                  'Результат: $score из ${questions.length}',
                  style: TextStyle(fontSize: 25.fh),
                ),
                SizedBox(height: 20.fh),
                GestureDetector(
                  onTap: reset,
                  child: Container(
                    height: 50.fh,
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Center(
                      child: Text(
                        'Пройти заново',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
              SizedBox(height: 20.fh),
              Text('Гебекова Юлдуз, группа 419'),
            ],
          ),
        ),
      ),
    );
  }
}
