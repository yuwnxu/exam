import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pm03_flutter/main.dart';

void main() {
  Future<void> tap(WidgetTester tester, String label) async {
    final button = find.text(label).first;
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  testWidgets('Переход и сброс таймера', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tap(tester, 'Pomodoro');
    expect(find.text('25:00'), findsOneWidget);
    await tap(tester, 'Пропустить фазу');
    expect(find.text('05:00'), findsOneWidget);
    expect(find.text('Циклов: 0'), findsOneWidget);
    await tap(tester, 'Сброс');
    expect(find.text('00:00'), findsOneWidget);
  });

  testWidgets('Добавление и удаление задачи', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tap(tester, 'Список задач');
    await tester.enterText(find.byType(TextField), 'Проверить');
    await tap(tester, 'Добавить');
    expect(find.text('Проверить'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();
    expect(find.text('Проверить'), findsNothing);
  });

  testWidgets('Полный квиз', (tester) async {
    await tester.pumpWidget(const MyApp());
    for (final s in ['Квиз','404','Далее','CSS','Далее','push','Завершить']) {
      await tap(tester, s);
    }
    expect(find.text('Результат: 3 из 3'), findsOneWidget);
  });

  testWidgets('Победа по первой строке', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tap(tester, 'Крестики-нолики');
    for (var i in [0,3,1,4,2]) {
      final cell = find.descendant(of: find.byType(GridView), matching: find.byType(Card)).at(i);
      await tester.ensureVisible(cell);
      await tester.tap(cell);
      await tester.pumpAndSettle();
    }
    expect(find.text('Победил X'), findsOneWidget);
  });

  testWidgets('Деление на ноль', (tester) async {
    await tester.pumpWidget(const MyApp());
    for (final s in ['Калькулятор','7','÷','0','=']) {
      await tap(tester, s);
    }
    expect(find.text('Ошибка'), findsOneWidget);
  });
}
