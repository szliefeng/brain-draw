import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OpenScrollContent extends StatelessWidget {
  final Animation? openAnim;
  final Animation? lockAnim;
  final String? title;
  final GameProfileBean? gameProfileBean;

  OpenScrollContent({this.openAnim, this.lockAnim, this.title, this.gameProfileBean, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 298.tws_1_5,
      height: 280.tws_1_5,
      child: openAnim == null
          ? SizedBox.shrink()
          : Stack(
              alignment: Alignment.center,
              children: [
                _Image(
                  openAnim: openAnim,
                  gameProfileBean: gameProfileBean,
                ),
                _Top(
                  openAnim: openAnim,
                  title: title,
                ),
                _Bottom(openAnim: openAnim),
                _Lock(lockAnim: lockAnim),
              ],
            ),
    );
  }
}

class _Top extends StatelessWidget {
  final Animation? openAnim;
  final String? title;

  _Top({this.openAnim, this.title});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: openAnim!,
      builder: (_, child) => Transform.translate(
        offset: openAnim!.drive(Tween<Offset>(begin: Offset.zero, end: Offset(0, -104.tws_1_5))).value,
        child: child,
      ),
      child: Container(
        width: 298.tws_1_5,
        height: 45.tws_1_5,
        margin: EdgeInsets.only(bottom: 26.tws_1_5),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcScrollTop)),
        ),
        alignment: Alignment.center,
        child: AnimatedBuilder(
          animation: openAnim!,
          builder: (_, child) => Opacity(
            opacity: openAnim!.value,
            child: child,
          ),
          child: StrokeTextWidget(
            text: title,
            fontSize: 18.sp,
            secondColor: Color(0xffFFCB20),
            strokeWidth: 3.w,
          ),
        ),
      ),
    );
  }
}

class _Bottom extends StatelessWidget {
  final Animation? openAnim;

  _Bottom({this.openAnim});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: openAnim!,
      builder: (_, child) => Transform.translate(
        offset: openAnim!.drive(Tween<Offset>(begin: Offset.zero, end: Offset(0, 104.tws_1_5))).value,
        child: child,
      ),
      child: Container(
        width: 298.tws_1_5,
        height: 45.tws_1_5,
        margin: EdgeInsets.only(top: 26.tws_1_5),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcScrollBottom)),
        ),
      ),
    );
  }
}

class _Lock extends StatelessWidget {
  final Animation? lockAnim;

  _Lock({this.lockAnim});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: lockAnim!,
      builder: (_, child) => Opacity(
        opacity: lockAnim!.value,
        child: child,
      ),
      child: Container(
        width: 56.tws_1_5,
        height: 77.tws_1_5,
        margin: EdgeInsets.only(top: 6.tws_1_5),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcScrollLock)),
        ),
      ),
    );
  }
}

const String _storyPath =
    "M255.8499,402.3399 C222.2699,402.3399 172.1599,401.3399 114.7699,399.4199 C76.7099,398.1699 26.4899,396.1699 -0.0001,394.6599 C3.5599,367.7799 6.4699,339.9499 8.6299,311.9599 C11.5599,274.0799 13.0499,236.7799 13.0499,201.0999 C13.0499,165.6899 11.5899,128.6799 8.6999,91.0999 C6.5599,63.1699 3.6799,35.4599 0.1399,8.6199 C19.4099,7.4099 63.5499,5.2299 114.9399,3.3199 C155.6999,1.8099 213.2299,-0.0001 255.8499,-0.0001 C298.4709,-0.0001 356.0999,1.8099 396.8499,3.3199 C448.3399,5.2399 492.5299,7.4099 511.8499,8.6299 C508.3199,35.4499 505.4399,63.1999 503.2899,91.0899 C500.3999,128.6799 498.9399,165.6899 498.9399,201.0899 C498.9399,236.7699 500.4309,274.0899 503.3599,311.9499 C505.5199,339.9499 508.4309,367.7599 511.9899,394.6509 C492.9199,395.7699 449.9899,397.6509 397.0699,399.4099 C339.5899,401.2999 289.4899,402.3399 255.8499,402.3399 Z";

class _Image extends StatelessWidget {
  final Animation? openAnim;
  final GameProfileBean? gameProfileBean;

  _Image({this.openAnim, this.gameProfileBean});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 258.tws_1_5,
      height: 203.tws_1_5,
      child: ClipPath(
        clipper: _ImageClipper(openAnim: openAnim),
        child: Material(
          color: Color(0xffefefef),
          clipBehavior: Clip.antiAlias,
          shape: ClipperShapeBorder(_storyPath, Size(512, 403), borderWidth: 4.w),
          child: MaterialView(gameProfileBean!, false),
        ),
      ),
    );
  }
}

class _ImageClipper extends CustomClipper<Path> {
  final Animation? openAnim;

  _ImageClipper({this.openAnim}) : super(reclip: openAnim);

  @override
  Path getClip(Size size) {
    var offset = size.height / 2 * openAnim!.value;
    return Path()
      ..moveTo(0, size.height / 2 - offset)
      ..lineTo(size.width, size.height / 2 - offset)
      ..lineTo(size.width, size.height / 2 + offset)
      ..lineTo(0, size.height / 2 + offset)
      ..close();
  }

  @override
  bool shouldReclip(covariant _ImageClipper oldClipper) => oldClipper.openAnim != openAnim;
}
