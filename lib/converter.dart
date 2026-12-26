import 'package:flutter/material.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  var controller = TextEditingController();

  String category = 'Длина';
  String from = 'м';
  String to = 'см';

  List<String> categories = ['Длина', 'Вес', 'Температура'];
  List<String> units = ['мм', 'см', 'м', 'км'];

  Map<String, double> factors = {
    'мм': 0.001,
    'см': 0.01,
    'м': 1,
    'км': 1000,
    'мг': 0.000001,
    'г': 0.001,
    'кг': 1,
    'т': 1000,
  };

  void changeCategory(String value) {
    setState(() {
      category = value;

      if (category == 'Длина') {
        units = ['мм', 'см', 'м', 'км'];
      } else if (category == 'Вес') {
        units = ['мг', 'г', 'кг', 'т'];
      } else {
        units = ['°C', '°F', 'K'];
      }

      from = units[0];
      to = units[1];
    });
  }

  String calculate() {
    if (controller.text.trim().isEmpty) return '';

    var number = double.tryParse(controller.text.trim().replaceAll(',', '.'));

    if (number == null || !number.isFinite) return 'Некорректный ввод';

    double result;

    if (category == 'Температура') {
      double celsius = number;

      if (from == '°F') celsius = (number - 32) * 5 / 9;
      if (from == 'K') celsius = number - 273.15;

      if (celsius < -273.15) return 'Некорректная температура';

      result = celsius;
      if (to == '°F') result = celsius * 9 / 5 + 32;
      if (to == 'K') result = celsius + 273.15;
    } else {
      if (number < 0) return 'Введите положительное значение или ноль';
      result = number * factors[from]! / factors[to]!;
    }

    if (!result.isFinite) return 'Слишком большое число';

    return double.parse(result.toStringAsPrecision(12)).toString();
  }

  void swap() {
    setState(() {
      String temp = from;
      from = to;
      to = temp;
    });
  }

  Widget dropdown(String value, List<String> items, Function(String) change) {
    return DropdownButton<String>(
      value: value,
      isExpanded: true,
      items: items.map((item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) change(value);
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Конвертер величин')),
      body: Center(
        child: SizedBox(
          width: 400,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Категория'),
                dropdown(category, categories, changeCategory),
                SizedBox(height: 15),
                TextField(
                  controller: controller,
                  keyboardType: TextInputType.numberWithOptions(
                    decimal: true, signed: true,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Введите значение',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
                SizedBox(height: 15),
                Text('Исходная единица'),
                dropdown(from, units, (value) {
                  setState(() {
                    from = value;
                  });
                }),
                Text('Целевая единица'),
                dropdown(to, units, (value) {
                  setState(() {
                    to = value;
                  });
                }),
                SizedBox(height: 15),
                GestureDetector(
                  onTap: swap,
                  child: Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text('Поменять единицы местами',
                        style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text('Результат'),
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(calculate(), style: TextStyle(fontSize: 22)),
                ),
                SizedBox(height: 20),
                Text('Гебекова Юлдуз, группа 419',
                  textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
