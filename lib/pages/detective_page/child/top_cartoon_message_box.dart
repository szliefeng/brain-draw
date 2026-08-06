import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopCartoonMessageBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<DetectiveModel, String>(
      builder: (_, text, child) => AnimatedSwitcher(
        duration: Duration(milliseconds: 225),
        reverseDuration: Duration(milliseconds: 150),
        switchInCurve: Curves.ease,
        transitionBuilder: (child, animation) => ScaleTransition(
          scale: animation,
          child: child,
          alignment: Alignment.topLeft,
        ),
        child: Container(
          key: ValueKey(text),
          alignment: Alignment.topLeft,
          child: _MessageBox(text),
        ),
      ),
      selector: (_, model) => model.tipText ?? '',
    );
  }
}

class _MessageBox extends StatelessWidget {
  final String _clipperPath =
      "m124.981 81.331c-16.877-.318-32.4-4.578-45.947-5.441a131.394 131.394 0 0 0 -16.348.205c-6.217.369-11.619.732-15.973-.205-16.737-2.977-24.117-8.4-27.632-15.07a30.233 30.233 0 0 1 -2.931-10.73c-.325-2.656.3-4.389 0-7.254.195-1.844-.464-4.814-.28-6.771.092-1 .2-2.021.324-3.043-2.573-2.459-7.388-6.213-12.188-5.471-2.751.424-2.547-1.209-.155-2.836 2.709-1.848 8.231-3.7 15.455-2.551 3.463-6.363 10.86-11.7 27.407-14.635 13.961-3.018 38.478-4.48 68.981-5.238 18.869-.475 38.757-.311 59.913-.15 13.392.105 27.3.205 41.778.15 12.518-.65 31.1-.01 34.119 0 11.459.684 62.61-1.158 90.217 4.8 13.966 2.482 21.416 6.666 25.62 11.949 2.457 3.086 2.751 6.291 3.47 10.08.714 3.73 1.852 8.135 2.277 12.154-.355 3.355-.534 6.717-1.029 10.076-1.533 10.445-6.222 19.818-30.339 24.1-9.347 2.018-23.423 3.346-40.994 4.234a216.735 216.735 0 0 1 -22.325-.584c-6.931-.4-14.191-.8-21.536-.678-24.876.414-20.232.613-32.261.434-2.636.01-15 2.457-18.285 2.471-13.172-.055-13.986-2.416-27.178-2.471-9.357-.045-18.07.6-26.584 1.248-8.262.625-16.337 1.25-24.631 1.25q-1.467.004-2.945-.023z";

  final String text;

  final Key? key;

  _MessageBox(this.text, {this.key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (text == null) return SizedBox.shrink();

    return Material(
      color: Color(0xffFFE99F),
      shape: ClipperShapeBorder(_clipperPath, Size(375, 83), borderWidth: 2.w),
      child: Container(
        padding: EdgeInsets.only(left: 22.w, right: 20.w, top: 11.w, bottom: 12.w),
        child: Text(
          text,
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
