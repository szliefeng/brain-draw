import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    Provider.of<PayModel>(context, listen: false).setContext(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            RaisedButton(
              onPressed: () {
                PageConfig.instance.startGamePage(context);
              },
              child: Text("Play"),
            ),
          ],
        ),
      ),
      floatingActionButton: RaisedButton(
        onPressed: () {
          PageConfig.instance.startTestPage(context);
        },
        child: Text("Test"),
      ),
    );
  }
}
