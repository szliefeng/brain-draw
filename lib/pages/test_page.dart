import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/press_animation_image.dart';
import 'package:flutter/material.dart';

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
        child: Column(mainAxisAlignment: MainAxisAlignment.center, mainAxisSize: MainAxisSize.min, children: [
          Expanded(
            flex: 1,
            child: PressAnimationImage(
              firstImage: R.assetsImagesGameClearButton,
              secondImage: R.assetsImagesGameHintButton,
              width: 79,
              height: 79,
              onClick: () {
                debugPrint("点击");
              },
            ),
          )
        ]),
      )),
    );
  }
}
