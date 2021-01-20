import 'package:bestBrain/dialog/pet_task_dialog/pet_task_model.dart';
import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/model/db/provider/pet_task_db_provider.dart';
import 'package:bestBrain/model/provider/ad_model.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/brush_list_model.dart';
import 'package:bestBrain/model/provider/detective_anim_model.dart';
import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/model/provider/detective_paint_board_model.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_help_model.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_like_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_scene_switch_model.dart';
import 'package:bestBrain/model/provider/game_model/game_test_mode_model.dart';
import 'package:bestBrain/model/provider/game_story_end_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/provider/internal_ad_model.dart';
import 'package:bestBrain/model/provider/jail_model.dart';
import 'package:bestBrain/model/provider/level_list_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/game_model/paint_board_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/provider/pet_upgrade_no_coin_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/provider/settings_tool_model.dart';
import 'package:bestBrain/model/provider/sign_in_model.dart';
import 'package:bestBrain/model/provider/story_list_model.dart';
import 'package:bestBrain/pages/erase_page/erase_identify_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ad_manager_plugin/flutter_ad_manager.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';

class ProviderConfig {
  factory ProviderConfig() => _getInstance();

  static ProviderConfig get instance => _getInstance();

  static ProviderConfig _instance;

  static ProviderConfig _getInstance() {
    if (_instance == null) {
      _instance = ProviderConfig._internal();
    }
    return _instance;
  }

  ProviderConfig._internal();

  getGlobal({Widget child}) {
    return MultiProvider(
      providers: [
        RouteObserverProvider(),
        ChangeNotifierProvider(create: (_) => RemoteConfigModel()),
        ChangeNotifierProvider(create: (_) => GlobalModel()),
        ChangeNotifierProvider(create: (_) => AdMobModel()),
        ChangeNotifierProvider(create: (_) => AdModel()),
        ChangeNotifierProvider(create: (_) => PayModel()),
        ChangeNotifierProvider(create: (_) => PetModel()),
        ChangeNotifierProvider(create: (_) => PlayerModel()),
        ChangeNotifierProvider(create: (_) => SettingsToolModel()),
        ChangeNotifierProvider(create: (_) => LockModeModel()),
        ChangeNotifierProvider(create: (context) => PetRewardedLevelModel(context)),
        // ChangeNotifierProvider(create: (context) => PetTaskModel(context)),
      ],
      child: child,
    );
  }

  getHome({Widget child}) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeModel()),
        ChangeNotifierProvider(create: (_) => HomePetModel()),
        ChangeNotifierProvider(create: (_) => HomeDetectiveModel()),
        ChangeNotifierProvider(create: (_) => LevelListModel()),
        ChangeNotifierProvider(create: (context) => StoryListModel(context)),
        ChangeNotifierProvider(create: (_) => HomeSceneModel()),
        ChangeNotifierProvider(create: (_) => PetUpgradeNoCoinModel()),
      ],
      child: child,
    );
  }

  getGame({Widget child, int level, int gameMode}) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GameSceneSwitchModel()),
        ChangeNotifierProvider(create: (_) => GameHelpModel()),
        ChangeNotifierProvider(create: (_) => GameDrawAnswerModel()),
        ChangeNotifierProvider(create: (_) => GameTestModeModel()),
        ChangeNotifierProvider(create: (_) => PaintBoardModel()),
        ChangeNotifierProvider(create: (context) => GameLevelTitleModel(context)),
        ChangeNotifierProvider(create: (_) => GameTimingModeModel()),
        ChangeNotifierProvider(create: (_) => GameLikeModel()),
        ChangeNotifierProvider(create: (context) => GameModel(context, selectLevel: level, gameMode: gameMode)),
        ChangeNotifierProvider(create: (_) => ErasePainterModel()),
        ChangeNotifierProxyProvider2<ErasePainterModel, GameModel, EraseIdentifyModel>(
          create: (_) => EraseIdentifyModel(),
          update: (_, paintModel, gameModel, identifyModel) => identifyModel
            ..setErasePainterModel(paintModel)
            ..setEraseGameModel(gameModel),
        )
      ],
      child: child,
    );
  }

  getSignIn({Widget child}) {
    return ChangeNotifierProvider(
      create: (_) => SignInModel(),
      child: child,
    );
  }

  getGameStoryEnd({Widget child}) {
    return ChangeNotifierProvider(
      create: (_) => GameStoryEndModel(),
      child: child,
    );
  }

  getBrushListModel({Widget child}) {
    return ChangeNotifierProvider(
      create: (_) => BrushListModel(),
      child: child,
    );
  }

  getDetectiveModel({Widget child, int level}) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DetectiveModel(level: level)),
        ChangeNotifierProvider(create: (_) => PeopleChooseModel()),
        ChangeNotifierProvider(create: (_) => DetectiveAnimModel()),
        ChangeNotifierProvider(create: (_) => DetectivePaintBoardModel()),
      ],
      child: child,
    );
  }

  getJailModel({Widget child, PeopleSvgPath peopleSvgPath, String tag}) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => JailModel(peopleSvgPath, tag)),
      ],
      child: child,
    );
  }

  getInternalAdModel({Widget child, @required AdDetailLocal adDetailLocal, @required int seconds}) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => InternalAdModel(adDetailLocal, seconds)),
      ],
      child: child,
    );
  }
}
