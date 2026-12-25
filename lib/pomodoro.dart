import 'dart:async';
import 'package:vize/vize.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Timer? timer;
  int seconds = 1500;
  int cycles = 0;
  bool isRunning = false;
  bool isPomodoro = true;
  String phase = 'Работа';

  var work = TextEditingController(text: '25');
  var shortBreak = TextEditingController(text: '5');
  var longBreal = TextEditingController(text: '15');

  String time() {
    var minute = (seconds ~/ 60).toString().padLeft(2, '0');
    var second = (seconds % 60).toString().padLeft(2, '0');
    return '$minute:$second';
  }

  void start() {
    if(isRunning) return;
    if(seconds == 0) seconds = 1500;
    isRunning = true;
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {
        seconds--;
        if (seconds == 0) {
          pause();
        }
      });
    });
  }

  void pause() {
    timer?.cancel();
    isRunning = false;
  }

  void reset() {
    pause();
    setState(() {
      seconds = 0;
      cycles = 0;
      phase = 'Работа';
    });
  }

@override
  void dispose() {
    timer?.cancel();
    work.dispose();
    shortBreak.dispose();
    longBreal.dispose();
    super.dispose();
  }

Widget button(String text, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      alignment: Alignment.center,
      padding: pa(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text),
    ),
  );
}
  @override
  Widget build(BuildContext context) {
    Vize.init(context, figmaHeight: 852, figmaWidth: 393);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Container(
            width: 400.fw,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: pa(20),
                  decoration: BoxDecoration(
                    color: Colors.pinkAccent,
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Column(
                    children: [
                      Text(phase, style: TextStyle(fontSize: 20.fh),),
                      Text(time(), style: TextStyle(fontSize: 60.fh, fontWeight: FontWeight.bold),),
                      SizedBox(height: 15.fh),
                      Row(
                        children: [
                          Expanded(child: 
                        
                         button('Старт', start),
                         ),
                         SizedBox(width: 10.fw),
                         Expanded(child: button('Пауза', pause)),
                          SizedBox(width: 10),
                        Expanded(
                          child: button('Сброс', reset),
                        ),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}