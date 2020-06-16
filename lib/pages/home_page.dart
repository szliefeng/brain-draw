import 'package:bestBrain/config/page_config.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        alignment: Alignment.center,
        child: RaisedButton(
          onPressed: () {
            PageConfig.instance.startGamePage(context);
          },
          child: Text("Play"),
        ),
      ),
    );
  }
}
