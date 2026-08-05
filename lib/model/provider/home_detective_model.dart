import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/model/logic/home_detective_logic.dart';
import 'package:bestBrain/utils/build_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'global_model.dart';

class HomeDetectiveModel with ChangeNotifier {
  BuildContext? context;

late   HomeDetectiveLogic logic;

late   GlobalModel globalModel;

late   BuildText buildTaskTitle;
late   BuildText buildTaskDesc;
  String? photoImage;
  PeopleSvgPath? peopleSvgPath;
late   bool isApproved;

  bool showGo = true;

  HomeDetectiveModel() {
    logic = HomeDetectiveLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);

      await logic.getData();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
