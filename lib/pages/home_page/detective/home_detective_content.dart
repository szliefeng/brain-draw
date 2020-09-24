import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/pages/home_page/detective/detective_task_card.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'home_detective_go.dart';

class HomeDetectiveContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Align(
          alignment: Alignment(0, -0.5),
          child: Selector<HomeDetectiveModel, Tuple2>(
            builder: (_, tuple, child) {
              var customsPass = tuple.item1;
              var gameDetectiveBean = tuple.item2;

              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                transitionBuilder: (child, transitions) => MySlideTransition(
                  child: child,
                  direction: AxisDirection.left,
                  position: transitions,
                ),
                child: DetectiveTaskCard(
                  key: ValueKey(customsPass),
                  customsPass: customsPass,
                  gameDetectiveBean: gameDetectiveBean,
                ),
              );
            },
            selector: (_, model) => Tuple2(model.customsPass, model.gameDetectiveBean),
          ),
        ),
        Align(
          alignment: Alignment(0, 0.8),
          child: Selector<HomeDetectiveModel, bool>(
            builder: (_, showGo, child) => AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Visibility(
                key: ValueKey(showGo),
                visible: showGo,
                child: HomeDetectiveGo(),
              ),
            ),
            selector: (_, model) => model.showGo,
          ),
        ),
      ],
    );
  }
}
