import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tutorial_coach_mark/animated_focus_light.dart';
import 'package:tutorial_coach_mark/target_focus.dart';
import 'package:tutorial_coach_mark/target_position.dart';
import 'package:tutorial_coach_mark/util.dart';

class TutorialCoachMarkWidget extends StatefulWidget {
  final List<TargetFocus>? targets;
  final Function(TargetFocus)? clickTarget;
  final Function()? finish;
  final Color colorShadow;
  final double opacityShadow;
  final double paddingFocus;
  final Function()? clickSkip;
  final AlignmentGeometry alignSkip;
  final String textSkip;
  final TextStyle textStyleSkip;

  const TutorialCoachMarkWidget(
      {Key? key,
      this.targets,
      this.finish,
      this.paddingFocus = 10,
      this.clickTarget,
      this.alignSkip = Alignment.bottomRight,
      this.textSkip = "SKIP",
      this.clickSkip,
      this.colorShadow = Colors.black,
      this.opacityShadow = 0.8,
      this.textStyleSkip = const TextStyle(color: Colors.white)})
      : super(key: key);

  @override
  TutorialCoachMarkWidgetState createState() =>
      TutorialCoachMarkWidgetState();
}

class TutorialCoachMarkWidgetState extends State<TutorialCoachMarkWidget> {
  StreamController _controllerFade = StreamController<double>.broadcast();
  StreamController _controllerTapChild = StreamController<void>.broadcast();

  TargetFocus? currentTarget;

  void loadNext(){
    _controllerTapChild.add(null);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: <Widget>[
          AnimatedFocusLight(
            targets: widget.targets,
            finish: widget.finish,
            paddingFocus: widget.paddingFocus,
            colorShadow: widget.colorShadow,
            opacityShadow: widget.opacityShadow,
            clickTarget: (target) {
              if (widget.clickTarget != null) widget.clickTarget?.call(target);
            },
            focus: (target) {
              currentTarget = target;
              _controllerFade.sink.add(1.0);
            },
            removeFocus: () {
              _controllerFade.sink.add(0.0);
            },
            streamTap: _controllerTapChild.stream,
          ),
          _buildContents(),
//          _buildSkip()
        ],
      ),
    );
  }

  _buildContents() {
    return StreamBuilder(
      stream: _controllerFade.stream,
      initialData: 0.0,
      builder: (_, snapshot) {
        try {
          return AnimatedOpacity(
            opacity: snapshot.data,
            duration: Duration(milliseconds: 300),
            child: _buildPositionedsContents(),
          );
        } catch (err) {
          return Container();
        }
      },
    );
  }

  _buildPositionedsContents() {
    if (currentTarget == null) {
      return Container();
    }

    List<Widget> widgtes = <Widget>[];

    TargetPosition target = getTargetCurrent(currentTarget!)!;
    var positioned = Offset(target.offset.dx + target.size.width / 2,
        target.offset.dy + target.size.height / 2);
    double haloWidth;
    double haloHeight;
    if (currentTarget!.shape == ShapeLightFocus.Circle) {
      haloWidth = target.size.width > target.size.height
          ? target.size.width
          : target.size.height;
      haloHeight = haloWidth;
    } else {
      haloWidth = target.size.width;
      haloHeight = target.size.height;
    }
    haloWidth = haloWidth * 0.6 + widget.paddingFocus;
    haloHeight = haloHeight * 0.6 + widget.paddingFocus;

    double top;
    double left;

    widgtes = currentTarget!.contents!.map<Widget>((i) {
      top = positioned.dy;
      left = positioned.dx;

      if(i.align.y > 0){
        top += (context.size!.height - positioned.dy) * i.align.y;
      }else{
        top +=  positioned.dy * i.align.y;
      }

      if(i.align.x > 0){
        left += (context.size!.width - positioned.dx) * i.align.x;
      }else{
        left +=  positioned.dx * i.align.x;
      }
      return Positioned(
        top: top,
        left: left,
        child: GestureDetector(
          onTap: () {
            _controllerTapChild.add(null);
          },
          child: i.child,
        ),
      );
    }).toList();

    //加一个透明的大小一样的  用于点击关闭遮罩
    widgtes.add(Positioned(
      top: target.offset.dy,
      left: target.offset.dx,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          _controllerTapChild.add(null);
        },
        child: Container(
          width: target.size.width,
          height: target.size.height,
        ),
      ),
    ));

    return Stack(
      children: widgtes,
    );
  }

  @override
  void dispose() {
    _controllerFade.close();
    super.dispose();
  }
}
