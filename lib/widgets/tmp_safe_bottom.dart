import 'package:flutter/material.dart';

class TmpSafeBottom extends StatelessWidget {
  final color;

  TmpSafeBottom({this.color = Colors.transparent});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).padding.bottom,
      color: color,
    );
  }
}
