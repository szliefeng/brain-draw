import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';

void showEggSplitNotification(BuildContext context, String umeng, String image, int level) {
  _showSeePetNotification(
    context,
    umeng: umeng,
    image: image,
    beforeBlackText: S.of(context).notification_pass,
    centerRedText: ' $level ',
    afterBlackText: S.of(context).notification_more_levels,
  );
}

void showPetNotification(BuildContext context, String umeng, String image) {
  _showSeePetNotification(
    context,
    umeng: umeng,
    image: image,
    beforeBlackText: S.of(context).notification_pets,
  );
}

void _showSeePetNotification(BuildContext context, {String umeng, String image, String beforeBlackText, String afterBlackText, String centerRedText}) {
  OverlayEntry _overlayEntry;

  _overlayEntry = OverlayEntry(
    builder: (_) => Align(
      alignment: Alignment.topCenter,
      child: _NotificationAnim(
        onDismiss: () => _overlayEntry?.remove(),
        onClick: () {
          if (umeng != null) umengEvent(name: umeng);
          PageConfig.instance.popToHome(context);
        },
        image: image,
        beforeBlackText: beforeBlackText,
        afterBlackText: afterBlackText,
        centerRedText: centerRedText,
      ),
    ),
  );

  Overlay.of(context).insert(_overlayEntry);
}

class _NotificationAnim extends StatefulWidget {
  final VoidCallback onDismiss;
  final VoidCallback onClick;
  final Duration duration;
  final String image;
  final String beforeBlackText;
  final String afterBlackText;
  final String centerRedText;

  _NotificationAnim({
    this.onDismiss,
    this.onClick,
    this.duration = const Duration(seconds: 8),
    this.image,
    this.beforeBlackText,
    this.afterBlackText,
    this.centerRedText,
  });

  @override
  __NotificationAnimState createState() => __NotificationAnimState();
}

class __NotificationAnimState extends State<_NotificationAnim> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  Animation<Offset> _animation;
  Timer _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800), reverseDuration: const Duration(milliseconds: 250));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.elasticOut, reverseCurve: Curves.easeInBack).drive(Tween(begin: Offset(0, -1), end: Offset.zero));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) {
        widget.onDismiss?.call();
      }
    });

    _timer = Timer(widget.duration, () => _controller.reverse());

    _controller.forward();
  }

  @override
  void dispose() {
    _controller?.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: _SeePetNotification(
        onTap: () {
          _timer?.cancel();
          _controller.reverse();
          widget.onClick?.call();
        },
        image: widget.image,
        beforeBlackText: widget.beforeBlackText,
        afterBlackText: widget.afterBlackText,
        centerRedText: widget.centerRedText,
      ),
    );
  }
}

const _bgPath =
    'M30,0s90.286-.578,139.979,0S193-.687,228.771-.687,261.889.578,324.553,0c36.47-.337,66.479-.281,95.067-.175C439.658-.1,459.058-.622,479.427,0s17.914,2.313,55.557,2.313S630,0,630,0a30,30,0,0,1,30,30V99a30,30,0,0,1-30,30s-14.726-.658-74.722,0-99.624,2.633-165.26,2.633-44.454-1.975-97.285-2.633-114.041,0-114.041,0H30A30,30,0,0,1,0,99V30A30,30,0,0,1,30,0Z';

class _SeePetNotification extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String beforeBlackText;
  final String afterBlackText;
  final String centerRedText;

  _SeePetNotification({this.onTap, this.image, this.beforeBlackText, this.afterBlackText, this.centerRedText});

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
          child: Padding(
            padding: EdgeInsets.all(convertWidth(context, 5)),
            child: Row(
              children: <Widget>[
                Image.asset(
                  image,
                  width: convertWidth(context, 58),
                ),
                SizedBox(width: convertWidth(context, 15)),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: convertWidth(context, 2)),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          if (beforeBlackText != null) TextSpan(text: beforeBlackText),
                          if (centerRedText != null) TextSpan(text: centerRedText, style: TextStyle(color: HexColor('#F0504D'))),
                          if (afterBlackText != null) TextSpan(text: afterBlackText),
                        ],
                        style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold, height: 1.5),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: convertWidth(context, 15)),
                InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: onTap,
                  child: Image.asset(
                    R.assetsImagesIcNotificationNext,
                    width: convertWidth(context, 37),
                    height: convertWidth(context, 47),
                  ),
                ),
                SizedBox(width: convertWidth(context, 11)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
