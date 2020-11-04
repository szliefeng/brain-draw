import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';

class InternalAdTag extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      R.assetsImagesIcInternalAdTag,
      width: convertTableWidth(context, 67),
      height: convertTableWidth(context, 67),
      fit: BoxFit.fill,
    );
  }
}
