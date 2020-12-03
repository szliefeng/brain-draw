import 'package:bestBrain/model/logic/home_logic.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/home_main_line_list_model.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/provider/story_list_model.dart';
import 'package:bestBrain/widgets/pet_anim_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

const int PAGE_PET = 0;
const int PAGE_MAIN_LINE = 1;
const int PAGE_DETECTIVE = 2;

class HomeModel extends ChangeNotifier {
  BuildContext context;

  HomeLogic logic;

  GlobalModel globalModel;

  HomeMainLineListModel homeMainLineListModel;

  PlayerModel playerModel;

  StoryListModel storyListModel;

  HomePetModel homePetModel;

  AdMobModel adMobModel;

  bool isPetEditPage = false;

  bool isShowPetContinue = false;

  AnimationController petEditController;

  AnimationController eggController;

  int page = PAGE_MAIN_LINE;

  GlobalKey petTabKey = GlobalKey();
  GlobalKey groupTabKey = GlobalKey();
  GlobalKey currentItemKey = GlobalKey();

  GlobalKey mainTabKey = GlobalKey();
  GlobalKey storyTabKey = GlobalKey();
  GlobalKey currentStoryKey = GlobalKey();

  bool showTabDetectiveTip = false;
  bool showTabBalTip = false;

  AnimationController tabDetectiveTipController;

  PetDuckAnimController petDuckAnimController;

  HomeModel() {
    logic = HomeLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);
      this.homeMainLineListModel = Provider.of<HomeMainLineListModel>(context, listen: false);
      this.playerModel = Provider.of<PlayerModel>(context, listen: false);
      this.storyListModel = Provider.of<StoryListModel>(context, listen: false);
      this.homePetModel = Provider.of<HomePetModel>(context, listen: false);
      this.adMobModel = Provider.of<AdMobModel>(context, listen: false);

      logic.autoTask();
      logic.initEventBus();
    }
  }

  void setPetEditController(AnimationController animationController) {
    this.petEditController = animationController;
  }

  void setEggController(AnimationController animationController) {
    this.eggController = animationController;
  }

  void setTabDetectiveTipController(AnimationController controller){
    this.tabDetectiveTipController = controller;
  }

  void setPetDuckAnimController(PetDuckAnimController controller){
    this.petDuckAnimController = controller;
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    logic?.dispose();
    super.dispose();
  }
}
