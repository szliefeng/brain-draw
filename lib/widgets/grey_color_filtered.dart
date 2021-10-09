import 'package:flutter/material.dart';

class GreyColorFiltered extends StatelessWidget {

  final Widget child;
  final bool grey;

  GreyColorFiltered({@required this.child, this.grey = true});

  @override
  Widget build(BuildContext context) {
    /// 换一种灰度图的方式，上面这种，与共享原生的Banner同时显示的时候，ColorFiltered会失效
    // ColorFiltered(
    //   colorFilter: ColorFilter.mode(Colors.grey, status ? BlendMode.dst : BlendMode.saturation),
    //   child: child,
    // ),

    if (!grey) return child;

    return ColorFiltered(
      colorFilter: ColorFilter.matrix(<double>[
        0.2126, 0.7152, 0.0722, 0, 0,
        0.2126, 0.7152, 0.0722, 0, 0,
        0.2126, 0.7152, 0.0722, 0, 0,
        0, 0, 0, 1, 0,
      ]),
      child: child,
    );
  }
}
