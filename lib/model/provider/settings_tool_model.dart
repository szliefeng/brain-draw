import 'package:bestBrain/model/logic/settings_tool_logic.dart';
import 'package:flutter/material.dart';

class SettingsToolModel with ChangeNotifier{
  BuildContext? context;

late   SettingsToolLogic logic;

  bool music = true;

  bool vibrate = true;

  SettingsToolModel() {
    logic = SettingsToolLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      await logic.getMusic();
      await logic.getVibrate();
      logic.initSoundPlayer();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}