import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TopLevelMessageBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<DetectiveModel, String>(
      builder: (_, text, child) => AnimatedSwitcher(
        duration: Duration(milliseconds: 350),
        reverseDuration: Duration(milliseconds: 250),
        switchInCurve: Curves.easeOutBack,
        switchOutCurve: Curves.easeOut,
        transitionBuilder: (child, animation) => ScaleTransition(
          scale: animation,
          child: child,
        ),
        child: Container(
          key: ValueKey(text),
          alignment: Alignment.center,
          child: _MessageBox(text),
        ),
      ),
      selector: (_, model) => model.tipText ?? '',
    );
  }
}

class _MessageBox extends StatelessWidget {
  final String _clipperPath =
      "M429.21,5.52c15.76,2.48,24.17,6.67,28.92,12,2.77,3.09,3.11,6.29,3.92,10.08s2.09,8.14,2.57,12.15c-.4,3.36-.6,6.72-1.16,10.08-1.73,10.45-7,19.82-34.25,24.1-10.55,2-26.44,3.34-46.28,4.23-14.24.64-31.64-1.52-49.51-1.26-28.08.42-58.79,3-90.81,3.14l-10.39,0c-14.87-.06-32.6-3.12-47.5-3.18-22-.08-40.88,2.81-61.14,2.47-19-.32-36.57-4.57-51.87-5.44-15-.84-27.63,1.7-36.48,0C16.33,70.91,8,65.48,4,58.81A27.58,27.58,0,0,1,.72,48.08c-.36-2.66.34-4.39,0-7.25C.94,39,.2,36,.4,34.06a48.87,48.87,0,0,1,1.5-8.49,23,23,0,0,1,2.25-5.19C8,13.92,16.32,8.49,35.22,5.52,51,2.51,78.66,1,113.09.28c34.8-.77,72.64.15,114.8,0,14.13-.65,34.9,2.79,38.31,2.8C345.08,3.33,398.05-.44,429.21,5.52Z";

  final String text;

  final Key? key;

  _MessageBox(this.text, {this.key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (text == null) return SizedBox.shrink();

    return Material(
      color: Colors.white,
      shape: ClipperShapeBorder(_clipperPath, Size(464, 80), borderWidth: 2),
      child: Container(
        padding: EdgeInsets.only(left: 22, right: 20, top: 11, bottom: 12),
        child: Text(
          text,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
