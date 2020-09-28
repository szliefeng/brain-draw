import 'package:bestBrain/model/bean/game_detective_bean.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/routers/routers.dart';
import 'package:flutter/material.dart';

class TestDetectivePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Test Detective Page'),
      ),
      body: ListView.builder(
        itemBuilder: (_, index) => ListTile(
          title: Text('关卡 ${index + 1}'),
          subtitle: Text('${gameDetectiveList[index].title.value}'),
          onTap: () async {
            var sp = await SpUtil.instance;
            await sp.putInt(SharedPreferencesKeys.detectiveCustomsPass, index);
            Navigator.popUntil(context, ModalRoute.withName(Routes.home));
          },
        ),
        itemCount: gameDetectiveList.length,
      ),
    );
  }
}
