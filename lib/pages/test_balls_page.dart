import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:flutter/material.dart';

class TestBallsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Test Balls Page'),
      ),
      body: ListView.builder(
        itemBuilder: (_, index) => ListTile(
          title: Text('关卡 ${index + 1}'),
          subtitle: Text('LevelId: ${gameBallList[index].levelId}'),
          onTap: ()=> PageConfig.instance.startGamePage(context, selectLevel: index, gameMode: ballsMode),
        ),
        itemCount: gameBallList.length,
      ),
    );
  }
}
