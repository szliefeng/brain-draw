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
          child: Selector<HomeDetectiveModel, Tuple5>(
            builder: (_, tuple, child) => Hero(
              tag: 'detective_card',
              child: DetectiveTaskCard(
                taskTitle: tuple.item1,
                taskDesc: tuple.item2,
                peopleSvgPath: tuple.item3,
                photoImage: tuple.item4,
                isApproved: tuple.item5,
              ),
            ),
            selector: (_, model) => Tuple5(model.buildTaskTitle?.value, model.buildTaskDesc?.value, model.peopleSvgPath, model.photoImage, model.isApproved ?? false),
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
