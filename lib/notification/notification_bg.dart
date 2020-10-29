import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:flutter/material.dart';

const _bgPath =
    'M30,0s90.286-.578,139.979,0S193-.687,228.771-.687,261.889.578,324.553,0c36.47-.337,66.479-.281,95.067-.175C439.658-.1,459.058-.622,479.427,0s17.914,2.313,55.557,2.313S630,0,630,0a30,30,0,0,1,30,30V99a30,30,0,0,1-30,30s-14.726-.658-74.722,0-99.624,2.633-165.26,2.633-44.454-1.975-97.285-2.633-114.041,0-114.041,0H30A30,30,0,0,1,0,99V30A30,30,0,0,1,30,0Z';

class NotificationBg extends StatelessWidget {
  final Widget child;

  NotificationBg({@required this.child});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: convertWidth(context, 332),
        margin: EdgeInsets.only(top: convertWidth(context, 18.5)),
        child: Material(
          color: Colors.white,
          shape: ClipperShapeBorder(_bgPath, Size(664, 136), borderWidth: 4),
          clipBehavior: Clip.antiAlias,
          child: child,
        ),
      ),
    );
  }
}
