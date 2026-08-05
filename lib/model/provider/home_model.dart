import 'package:bestBrain/model/logic/home_logic.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/provider/story_list_model.dart';
import 'package:bestBrain/widgets/pet_anim_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

const int PAGE_PET = 0;
const int PAGE_MAIN_LINE = 1;
const int PAGE_STORY = 2;
const int PAGE_DETECTIVE = 3;

class HomeModel extends ChangeNotifier {
  BuildContext? context;

late   HomeLogic logic;

late   GlobalModel globalModel;

late   PlayerModel playerModel;

late   StoryListModel storyListModel;

late   HomePetModel homePetModel;

late   AdMobModel adMobModel;

late   PetRewardedLevelModel petRewardedLevelModel;

late   HomeSceneModel homeSceneModel;

  bool isPetEditPage = false;

  bool isShowPetContinue = false;

late   AnimationController petEditController;

late   AnimationController eggController;

  int page = PAGE_PET;

  GlobalKey petTabKey = GlobalKey();
  GlobalKey groupTabKey = GlobalKey();
  GlobalKey currentItemKey = GlobalKey();

  GlobalKey mainTabKey = GlobalKey();
  GlobalKey storyTabKey = GlobalKey();
  GlobalKey currentStoryKey = GlobalKey();

  bool showTabStoryTip = false;
  bool showTabDetectiveTip = false;

late   AnimationController tabStoryTipController;
late   AnimationController tabDetectiveTipController;

late   PetDuckAnimController petDuckAnimController;

  HomeModel() {
    logic = HomeLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);
      this.playerModel = Provider.of<PlayerModel>(context, listen: false);
      this.storyListModel = Provider.of<StoryListModel>(context, listen: false);
      this.homePetModel = Provider.of<HomePetModel>(context, listen: false);
      this.adMobModel = Provider.of<AdMobModel>(context, listen: false);
      this.petRewardedLevelModel = Provider.of<PetRewardedLevelModel>(context, listen: false);
      this.homeSceneModel = Provider.of<HomeSceneModel>(context, listen: false);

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

  void setTabStoryTipController(AnimationController controller) {
    this.tabStoryTipController = controller;
  }

  void setTabDetectiveTipController(AnimationController controller) {
    this.tabDetectiveTipController = controller;
  }

  void setPetDuckAnimController(PetDuckAnimController controller) {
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
