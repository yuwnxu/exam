import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: ThemeData(colorSchemeSeed: Colors.pink),
  home: const GamePage(),
));

class GamePage extends StatefulWidget {
  const GamePage({super.key});
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {

  final board = List.filled(9, '');
  String turn = 'X', result = '';
  final lines = const [[0,1,2],[3,4,5],[6,7,8],
    [0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]];
  int x = 0, o = 0;

  // Ход игрока и проверка результата
  void play(int i) {
    if (board[i] != '' || result != '') return;
    setState(() {
      board[i] = turn;
      if (lines.any((line) => line.every((cell) => board[cell] == turn))) {
        result = 'Победил $turn';
        if (turn == 'X') { x++; } else { o++; }
      } else if (!board.contains('')) {
        result = 'Ничья';
      } else {
        turn = turn == 'X' ? 'O' : 'X';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Крестики-нолики')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [

            Text('X — $x     O — $o', textAlign: TextAlign.center),
            Text(result.isEmpty ? 'Ходит $turn' : result,
              style: const TextStyle(fontSize: 24), textAlign: TextAlign.center),
            GridView.count(crossAxisCount: 3, shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (int i = 0; i < 9; i++)
                  Card(child: InkWell(onTap: () => play(i),
                    child: Center(child: Text(board[i], style: const TextStyle(fontSize: 40))))),
              ]),
            FilledButton(onPressed: () => setState(() {
              board.fillRange(0,9,'');
              turn = 'X';
              result = '';
            }), child: const Text('Новая партия')),

            const SizedBox(height: 24),
            const Text('Автор · Юлдуз', textAlign: TextAlign.center),
          ]),
        )),
      ),
    );
  }
}
