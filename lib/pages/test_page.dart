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
    return MaterialApp(
      home: Scaffold(
          body: Container(
              alignment: Alignment.center,
              child: Column(
                children: <Widget>[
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
                  Text(_tip)
                ],
              ))),
    );
  }
}
