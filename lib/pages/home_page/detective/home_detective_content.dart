import 'package:bestBrain/pages/home_page/detective/detective_task_card.dart';
import 'package:flutter/material.dart';

import 'home_detective_go.dart';

class HomeDetectiveContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Align(
          alignment: Alignment(0, -0.5),
          child: DetectiveTaskCard(),
        ),
        Align(
          alignment: Alignment(0, 0.8),
          child: HomeDetectiveGo(),
        ),
      ],
    );
  }
}
