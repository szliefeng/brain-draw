import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/widgets/detective_task_card.dart';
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
          child: Selector<HomeDetectiveModel, Tuple4>(
            builder: (_, tuple4, child) => Hero(
              tag: 'detective_card',
              child: DetectiveTaskCard(
                taskTitle: tuple4.item1,
                taskDesc: tuple4.item2,
                photoImage: tuple4.item3,
                isApproved: tuple4.item4,
              ),
            ),
            selector: (_, model) => Tuple4(model.buildTaskTitle?.value, model.buildTaskDesc?.value, model.photoImage, model.isApproved ?? false),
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
