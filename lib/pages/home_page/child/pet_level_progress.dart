import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';

class PetLevelProgress extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, bool>(
      builder: (_, isComplete, child) => isComplete == false ? _PetLevelProgress() : SizedBox.shrink(),
      selector: (_, model) => model.isComplete,
    );
  }
}

class _PetLevelProgress extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PlayAnimation<double>(
      tween: Tween(begin: 1.0, end: 0.0),
      duration: Duration(milliseconds: 500),
      delay: Duration(milliseconds: 4500),
      curve: Curves.ease,
      builder: (_, child, value) => Transform.scale(
        scale: value,
        alignment: Alignment(0.0, 1.0),
        child: child,
      ),
      child: Container(
        width: 231,
        // height: 78,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcPetLevelProgressBg), fit: BoxFit.fill),
        ),
        padding: EdgeInsets.only(bottom: 19.5),
        child: Selector<PetModel, int>(
          builder: (_, level, child) => Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              _TipText(level: petCompleteLevel - level),
              _ProgressBar(
                percent: level / petCompleteLevel,
              ),
            ],
          ),
          selector: (_, model) => model.level,
        ),
      ),
    );
  }
}

class _TipText extends StatelessWidget {
  final int level;

  _TipText({this.level});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 36.5),
      padding: EdgeInsets.all(5),
      alignment: Alignment(0, 0.2),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(text: S.of(context).notification_pass),
            TextSpan(text: ' $level ', style: TextStyle(color: HexColor('#F0504D'))),
            TextSpan(text: S.of(context).notification_more_levels),
          ],
          style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final double percent;

  _ProgressBar({this.percent = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 219,
      height: 22,
      child: Stack(
        children: <Widget>[
          Container(
            decoration: BoxDecoration(
              color: HexColor('#C7AE5A'),
              border: Border.all(width: 2),
              borderRadius: BorderRadius.circular(11),
            ),
          ),
          FractionallySizedBox(
            widthFactor: percent,
            child: Container(
              decoration: BoxDecoration(
                color: HexColor('#F7CC4D'),
                border: Border.all(width: 2),
                borderRadius: BorderRadius.circular(11),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
