import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(TestPage());
}

class TestPage extends StatefulWidget {
  @override
  _TestPageState createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  TextEditingController _controller;

  String _tip = "";

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          child: Column(
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          SizedBox(height: 30),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
          ),
          Text("当前最大关卡为 ${gameProfileList.length}"),
          RaisedButton(
            onPressed: () async {
              var parse = int.parse(_controller.text);
              if (parse > 0 && parse <= gameProfileList.length) {
                var spUtil = await SpUtil.instance;
                spUtil.putInt(SharedPreferencesKeys.customsPass, parse - 1);
                setState(() {
                  _tip = "选关成功";
                });
              } else {
                setState(() {
                  _tip = "选关失败";
                });
              }
            },
            child: Text("确定"),
          ),
          Text(_tip),
          SizedBox(height: 20),
          Expanded(flex: 1, child: LevelList())
        ],
      )),
    );
  }
}

class LevelList extends StatefulWidget {
  @override
  _LevelListState createState() => _LevelListState();
}

class _LevelListState extends State<LevelList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: gameProfileList.length,
        itemBuilder: (context, index) => InkWell(
              onTap: () async {
                var spUtil = await SpUtil.instance;
                spUtil.putInt(SharedPreferencesKeys.customsPass, index);
                PageConfig.instance.startGamePage(context);
              },
              child: Container(
                height: 50,
                alignment: Alignment.center,
                child: Text(
                  "level ${index + 1}   ${gameProfileList[index].answer.toString()}",
                  style: TextStyle(fontSize: 20, color: Colors.black, fontFamily: "baloob"),
                ),
              ),
            ));
  }
}
