import 'package:flutter/material.dart';
import 'package:vize/vize.dart';

void main() {
  runApp(TodoPage());
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  var controller = TextEditingController();

  List<String> tasks = [];
  List<bool> completed = [];

  void add() {
    if (controller.text.trim().isEmpty) return;

    setState(() {
      tasks.add(controller.text);
      completed.add(false);
      controller.clear();
    });
  }

  void delete(int index) {
    setState(() {
      tasks.removeAt(index);
      completed.removeAt(index);
    });
  }

  void changeStatus(int index) {
    setState(() {
      completed[index] = !completed[index];
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Vize.init(context, figmaHeight: 852, figmaWidth: 393);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: pa(20),
            child: Column(
              children: [
                Text('Мои задачи'),
                SizedBox(height: 10.fh),
                Container(
                  height: 40.fh,
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Введите задачу',
                    ),
                  ),
                ),
                SizedBox(height: 20.fh),
                GestureDetector(
                  onTap: add,
                  child: Container(
                    height: 40.fh,
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Center(
                      child: Text(
                        'Добавить',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.fh),
                Text('Количество задач: ${tasks.length}'),
                Text('Выполнено: ${completed.where((e) => e).length}'),
                SizedBox(height: 20.fh),
                Expanded(
                  child: ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 15.fh),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                changeStatus(index);
                              },
                              child: Container(
                                width: 25.fh,
                                height: 25.fh,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.deepPurple,
                                  ),
                                  borderRadius: BorderRadius.circular(5.r),
                                ),
                                child: completed[index]
                                    ? Icon(
                                        Icons.check,
                                        color: Colors.deepPurple,
                                        size: 20.fh,
                                      )
                                    : null,
                              ),
                            ),
                            SizedBox(width: 10.fw),
                            Expanded(
                              child: Text(tasks[index]),
                            ),
                            GestureDetector(
                              onTap: () {
                                delete(index);
                              },
                              child: Icon(Icons.delete),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Text('Гебекова Юлдуз, группа 419'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
