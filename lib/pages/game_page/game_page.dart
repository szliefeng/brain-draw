import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_help_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/child/game_hand.dart';
import 'package:bestBrain/pages/game_page/child/test_detect.dart';
import 'package:bestBrain/pages/game_page/child/game_bottom_guide_widget.dart';
import 'package:bestBrain/pages/game_page/child/game_bottom/game_bottom_operate_widget.dart';
import 'package:bestBrain/pages/game_page/child/game_congratulations_widget.dart';
import 'package:bestBrain/pages/game_page/child/game_top_tip.dart';
import 'package:bestBrain/pages/game_page/child/game_like_widget.dart';
import 'package:bestBrain/pages/game_page/child/game_more_than_people_widget.dart';
import 'package:bestBrain/pages/game_page/game_paint_board.dart';
import 'package:bestBrain/pages/game_page/child/game_reward_label_widget.dart';
import 'package:bestBrain/pages/game_page/child/game_top_bar_widget.dart';
import 'package:bestBrain/pages/game_page/main_line_show_helper.dart';
import 'package:bestBrain/widgets/game_pen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:tuple/tuple.dart';
import 'package:bestBrain/widgets/game_top_cartoon.dart';

import '../../model/provider/game_model/game_model.dart';
import 'child/game_main_container.dart';
import 'child/game_draw_tip_widget.dart';
import 'game_hint_change_widget.dart';
import 'child/game_top_tip.dart';
import 'child/game_timing_time_widget.dart';
import 'package:flutter_screenutil/size_extension.dart';

class GamePage extends StatefulWidget {
  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> with WidgetsBindingObserver, RouteAware, RouteObserverMixin {
  GameModel _gameModel;

  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_game_page");
    WidgetsBinding.instance.addObserver(this);
    _gameModel = Provider.of<GameModel>(context, listen: false);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didPushNext() {
    super.didPushNext();
    debugPrint("didPushNext");
    _gameModel.normalDrawImpl()?.gameTimingModeModel?.pause();
  }

  @override
  void didPopNext() {
    super.didPopNext();
    debugPrint("didPopNext");
    _gameModel.normalDrawImpl()?.gameTimingModeModel?.start(context);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      _gameModel.normalDrawImpl()?.gameTimingModeModel?.pause();
    } else if (state == AppLifecycleState.resumed) {
      _gameModel.normalDrawImpl()?.gameTimingModeModel?.start(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        resizeToAvoidBottomPadding: false,
        backgroundColor: Color(0xffF1F1F1),
        body: _BrainDrawMainWidget(),
      ),
    );
  }
}

class _BrainDrawMainWidget extends StatelessWidget {
  final _globalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final operateWidget = SafeArea(
      child: Stack(
        key: _globalKey,
        children: <Widget>[
          Positioned(
            left: 0,
            right: 0,
            bottom: 15.0.w + (bottomAdHeight),
            child: GameBottomOperateWidget(),
          ),
          Positioned(right: 14.w, top: 56.w, child: GameFollowTopBarWidget()),
          Positioned(left: 40.w, right: 40.w, top: 58.w, child: GameLevelTitleWidget()),
          Align(
            alignment: Alignment.topCenter,
            child: GameTopBarWidget(),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: GameTopCartoon(
              getBrandIndex: () {
                final model = Provider.of<GameModel>(context, listen: false);
                if (!model.isEraseMode) {
                  var index = 0;
                  if (model.baseGame.isCorrect || model.gameProfile == null) {
                    index = 0;
                  } else {
                    index = model.gameProfile.isScopeDetection ? 3 : 2;
                  }
                  return index;
                }
                return 0;
              },
              isGamePage: true,
            ),
          ),
          Positioned(left: 45.w, right: MediaQuery.of(context).size.width / 4, top: 65.w, child: GameCartoonWidget()),
          Positioned(left: 38.w, top: 58.w, child: AreaTipSelector()),
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: EdgeInsets.only(top: 49.w),
              child: GameMoreThanPeopleWidget(),
            ),
          ),
          Align(
            alignment: Alignment(1.0, -0.1),
            child: GameLikeWidget(),
          ),
        ],
      ),
    );

    return Selector<GameHelpModel, bool>(
      selector: (context, model) => model.isShowTutorial,
      builder: (_, isShowTutorial, child) => GamePen(
        child: Stack(
          fit: StackFit.expand,
          children: [
            GameMainContainer(),
            Selector<GameModel, bool>(
              selector: (context, model) => model.baseGame.isCorrect,
              builder: (context, isShow, child) => GameCongratulationsWidget(isShow),
            ),
            if (isShowTutorial) operateWidget,
            if (isShowTutorial) Overlay(key: GameHelpModel.overlayKey),
            PaintBoardSelector(),
            GameHand(),
            if (!isShowTutorial) operateWidget,
            Align(
              alignment: Alignment.bottomCenter,
              child: GameBottomGuideWidget(),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: GameNeedGuessWidget(),
            ),
            Positioned(
              bottom: 23.w + 79.w + (bottomAdHeight).toDouble(),
              left: (MediaQuery.of(context).size.width - 53.w * 2) / 4 - 10.w,
              child: GameDrawTipWidget(),
            ),
            Positioned(
              bottom: 80.w + (bottomAdHeight).toDouble(),
              right: (MediaQuery.of(context).size.width - 79.w * 2) / 4,
              child: Selector<GameModel, Tuple2<bool, int>>(
                builder: (_, tuple, child) => tuple.item1
                    ? SizedBox.shrink()
                    : GameHintChangeWidget(
                  "-1",
                  width: 79.w,
                  control: tuple.item2 == 0 ? CustomAnimationControl.STOP : CustomAnimationControl.PLAY_FROM_START,
                ),
                selector: (_, model) => Tuple2(model.isEraseMode, model.baseGame.hintRecordCount),
              ),
            ),
            Positioned(
              bottom: 70.w + (bottomAdHeight).toDouble(),
              left: 0,
              right: 0,
              child: Selector<GameModel, Tuple2<bool, int>>(
                builder: (_, tuple, child) => tuple.item1
                    ? GameHintChangeWidget(
                  "-1",
                  width: 79.w,
                  speed: 0.8,
                  control: tuple.item2 == 0 ? CustomAnimationControl.STOP : CustomAnimationControl.PLAY_FROM_START,
                  onDismiss: () {
                    final model = Provider.of<GameModel>(context, listen: false);
                    model.eraseDrawImpl().isShowTip = true;
                  },
                )
                    : SizedBox.shrink(),
                selector: (_, model) => Tuple2(model.isEraseMode, model.baseGame.hintRecordCount),
              ),
            ),
            Positioned(
              right: 0,
              top: 65.5.w,
              child: Selector<RemoteConfigModel, bool>(
                selector: (context, model) => model.isShowLabel,
                builder: (context, isShowLabel, child) => SafeArea(
                  child: isShowLabel ? GameRewardLabelWidget() : SizedBox.shrink(),
                ),
              ),
            ),
            if (TEST_DETECT)
              Align(
                alignment: Alignment.topCenter,
                child: TestDetect(),
              ),
          ],
        ),
      ),
    );
  }
}
