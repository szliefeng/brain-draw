import 'package:bestBrain/model/provider/home_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeDetectivePageView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: RaisedButton(
        onPressed: () => Provider.of<HomeModel>(context, listen: false).startDetective(context),
        child: Text('start'),
      ),
    );
  }
}
