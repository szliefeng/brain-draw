import 'package:bestBrain/model/logic/random_translate_logic.dart';
import 'package:flutter/material.dart';

class RandomTranslateModel with ChangeNotifier {
  BuildContext? context;

late   RandomTranslateLogic logic;

late   AnimationController animController;

late   Animation<Offset> offsetAnimation;

  RandomTranslateModel() {
    logic = RandomTranslateLogic(this);
  }

  void setContext(BuildContext context, {AnimationController? controller}) async {
    if (this.context == null) {
      this.context = context;
      this.animController = controller!;

      logic.initListener();
      logic.updateAnim(refresh: false);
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
