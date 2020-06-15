import 'package:flutter/material.dart';
import 'package:flutterhappydemo/game_page.dart';
import 'package:provider/provider.dart';

import 'model/provider/game_model.dart';
import 'model/provider/paint_board_model.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => PaintBoardModel()),
          ChangeNotifierProvider(create: (context) => GameModel(context)),
        ],
        child: GamePage(),
      ),
    );
  }
}
