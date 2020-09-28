import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/model/logic/home_detective_logic.dart';
import 'package:bestBrain/utils/build_text.dart';
import 'package:flutter/material.dart';

class HomeDetectiveModel with ChangeNotifier {
  BuildContext context;

  HomeDetectiveLogic logic;

  BuildText buildTaskTitle;
  BuildText buildTaskDesc;
  String photoImage;
  PeopleSvgPath peopleSvgPath;
  bool isApproved;

  bool showGo = true;

  HomeDetectiveModel() {
    logic = HomeDetectiveLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      await logic.getData();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    logic.dispose();
    super.dispose();
  }
}
