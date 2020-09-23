import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TopCartoonMessageBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<DetectiveModel, String>(
      builder: (_, text, child) => AnimatedSwitcher(
        duration: Duration(milliseconds: 800),
        reverseDuration: Duration(milliseconds: 150),
        switchInCurve: ElasticOutCurve(0.8),
        switchOutCurve: Curves.ease,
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
      selector: (_, model) => model.tipText,
    );
  }
}

class _MessageBox extends StatelessWidget {
  final String _clipperPath =
      "M109.9875,89.9727 C92.9785,89.6517 77.3385,85.3867 63.6835,84.5197 C58.1925,84.2497 52.6905,84.3187 47.2075,84.7257 C40.9445,85.0957 35.5055,85.4617 31.1145,84.5197 C14.2465,81.5407 6.8145,76.1017 3.2695,69.4187 C1.6235,66.0487 0.6215,62.4017 0.3145,58.6677 C-0.0085,56.0037 0.6165,54.2657 0.3145,51.3967 C0.5105,49.5497 -0.1495,46.5707 0.0315,44.6137 C0.2485,41.7477 0.6975,38.9047 1.3765,36.1097 C1.8415,34.3057 2.5135,32.5587 3.3805,30.9077 C6.8065,24.4327 14.2465,18.9957 31.1145,16.0177 C34.2975,15.3347 38.0225,14.7297 42.2395,14.1977 C41.2505,11.1697 38.4855,4.3687 33.2035,2.7477 C26.3515,0.6437 42.9325,-5.1143 56.2005,10.9097 C56.7285,11.5477 57.1925,12.1397 57.5965,12.6947 C69.7995,11.7707 84.3705,11.1697 100.6255,10.7647 C119.5825,10.2927 139.5585,10.4527 160.8075,10.6197 C174.3625,10.7197 188.4365,10.8197 203.0985,10.7647 C215.7125,10.1187 234.4385,10.7587 237.4805,10.7647 C249.0265,11.4497 300.5725,9.6077 328.3875,15.5807 C342.4615,18.0647 349.9695,22.2607 354.2085,27.5527 C356.6805,30.6467 356.9775,33.8567 357.7085,37.6577 C358.0485,39.4327 358.4855,41.3597 358.8965,43.3247 C359.6815,47.0767 359.8895,50.9287 359.5465,54.7467 C359.3905,56.4747 359.2185,58.2027 358.9635,59.9307 C357.4225,70.3987 352.6945,79.7937 328.3885,84.0857 C318.9725,86.1077 304.7885,87.4337 287.0795,88.3267 C279.5685,88.5147 272.0525,88.3187 264.5615,87.7397 C257.5875,87.3387 250.2775,86.9367 242.8845,87.0587 C217.8195,87.4787 222.5025,87.6747 210.3765,87.4947 C207.7185,87.5047 195.2615,89.9587 191.9515,89.9727 C178.6785,89.9177 177.8535,87.5497 164.5605,87.4947 C155.1395,87.4537 146.3675,88.0957 137.7985,88.7457 C129.4665,89.3737 121.3225,89.9997 112.9595,89.9997 C111.9715,89.9997 110.9815,89.9907 109.9875,89.9727 Z";

  final String text;

  final Key key;

  _MessageBox(this.text, {this.key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (text == null) return SizedBox.shrink();

    return Material(
      color: Color(0xffFFE99F),
      shape: ClipperShapeBorder(_clipperPath, Size(360, 90), borderWidth: 2),
      child: Container(
        padding: EdgeInsets.only(left: 30, right: 30, top: 15, bottom: 10),
        child: Text(
          text,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
