import 'package:flutter/material.dart';
import 'package:vize/vize.dart';

void main() {
  runApp(CalculatorPage());
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  var first = TextEditingController();
  var second = TextEditingController();

  String result = '0';

  void plus() {
    var a = double.tryParse(first.text) ?? 0;
    var b = double.tryParse(second.text) ?? 0;

    setState(() {
      result = (a + b).toString();
    });
  }

  void minus() {
    var a = double.tryParse(first.text) ?? 0;
    var b = double.tryParse(second.text) ?? 0;

    setState(() {
      result = (a - b).toString();
    });
  }

  void multiply() {
    var a = double.tryParse(first.text) ?? 0;
    var b = double.tryParse(second.text) ?? 0;

    setState(() {
      result = (a * b).toString();
    });
  }

  void divide() {
    var a = double.tryParse(first.text) ?? 0;
    var b = double.tryParse(second.text) ?? 0;

    setState(() {
      if (b == 0) {
        result = 'Делить на ноль нельзя';
      } else {
        result = (a / b).toString();
      }
    });
  }

  void reset() {
    setState(() {
      first.clear();
      second.clear();
      result = '0';
    });
  }

  Widget button(String text, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: pa(5),
          height: 50.fh,
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20.fh,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    first.dispose();
    second.dispose();
    super.dispose();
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
              Text(
                'Калькулятор',
                style: TextStyle(
                  fontSize: 25.fh,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20.fh),
              TextField(
                controller: first,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Первое число',
                ),
              ),
              SizedBox(height: 15.fh),
              TextField(
                controller: second,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Второе число',
                ),
              ),
              SizedBox(height: 20.fh),
              Row(
                children: [
                  button('+', plus),
                  button('-', minus),
                  button('*', multiply),
                  button('/', divide),
                ],
              ),
              SizedBox(height: 20.fh),
              Text(
                'Результат: $result',
                style: TextStyle(fontSize: 22.fh),
              ),
              SizedBox(height: 20.fh),
              Row(
                children: [
                  button('Сброс', reset),
                ],
              ),
              SizedBox(height: 20.fh),
              Text('Гебекова Юлдуз, группа 419'),
            ],
          ),
        ),
      ),
    );
  }
}
