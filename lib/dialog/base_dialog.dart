import 'package:flutter/material.dart';

class BaseDialog extends StatefulWidget {
  final Widget child;

  BaseDialog({@required this.child});

  @override
  _BaseDialogState createState() => _BaseDialogState();
}

class _BaseDialogState extends State<BaseDialog> with SingleTickerProviderStateMixin {

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: widget.child,
    );
  }
}
