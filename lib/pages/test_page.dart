import 'package:bestBrain/widgets/flare_view.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(TestFlrPage());
}

class TestFlrPage extends StatefulWidget {
  @override
  _TestFlrPageState createState() => _TestFlrPageState();
}

class _TestFlrPageState extends State<TestFlrPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(child:
        FlareView("assets/animations/apple.flr", "Hit"),
        )
      ),
    );
  }
}
