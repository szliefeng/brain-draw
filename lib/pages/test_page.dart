import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/flare_view.dart';
import 'package:bestBrain/widgets/press_animation_image.dart';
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
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
          body: Container(
              alignment: Alignment.center,
              child: Stack(
                children: <Widget>[
                  FlareView(
                    "assets/animations/congratulate.flr",
                    nextPlayAnimationName: "congratulate",
                  )
                ],
              ))),
    );
  }
}
