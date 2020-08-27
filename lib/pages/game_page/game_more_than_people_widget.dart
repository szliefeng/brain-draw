import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameMoreThanPeopleWidget extends StatefulWidget {
  @override
  _GameMoreThanPeopleWidgetState createState() => _GameMoreThanPeopleWidgetState();
}

class _GameMoreThanPeopleWidgetState extends State<GameMoreThanPeopleWidget> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<GameLevelTitleModel, String>(
        selector: (context, model) => model.moreThanLabel,
        builder: (context, label, child) => AnimatedSwitcher(
          duration: Duration(milliseconds: 250),
          transitionBuilder: (child, animation) => MySlideTransition(
            child: child,
            position: animation,
            direction: AxisDirection.right,
          ),
          child: label.isEmpty
              ? SizedBox.shrink()
              : Container(
                  margin: EdgeInsets.symmetric(horizontal: 28),
                  constraints: BoxConstraints(maxWidth: 301 * 1.1, maxHeight: 58 * 1.1),
                  child: AspectRatio(
                    aspectRatio: 301 / 58,
                    child: Stack(
                      children: [
                        Positioned.fill(child: Image.asset(R.assetsImagesGameMoreThanBg)),
                        Align(
                          alignment: Alignment(0.0, -0.2),
                          child: Text(
                            S.of(context).youBeatLabelOfPeople(label),
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontFamily: getFamilyName(context),
                              fontWeight: getFontWeight(context),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
