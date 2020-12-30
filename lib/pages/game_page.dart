import 'dart:typed_data';

import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_test_mode_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/child/game_hand_tip.dart';
import 'package:bestBrain/pages/game_page/game_answer_title_widget.dart';
import 'package:bestBrain/pages/game_page/game_bottom_operate_widget.dart';
import 'package:bestBrain/pages/game_page/game_congratulations_widget.dart';
import 'package:bestBrain/pages/game_page/game_hint_change_widget.dart';
import 'package:bestBrain/pages/game_page/game_level_title_widget.dart';
import 'package:bestBrain/pages/game_page/game_like_widget.dart';
import 'package:bestBrain/pages/game_page/game_more_than_people_widget.dart';
import 'package:bestBrain/pages/game_page/game_paint_board.dart';
import 'package:bestBrain/pages/game_page/game_reward_label_widget.dart';
import 'package:bestBrain/pages/game_page/game_top_bar_widget.dart';
import 'package:bestBrain/utils/level_show_dialog_helper.dart';
import 'package:bestBrain/widgets/game_pen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:tuple/tuple.dart';
import 'package:bestBrain/widgets/game_top_cartoon.dart';
import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';

import '../model/provider/game_model/game_model.dart';
import 'game_page/child/game_container.dart';
import 'game_page/game_draw_tip_widget.dart';
import 'game_page/game_hint_change_widget.dart';
import 'game_page/game_level_title_widget.dart';
import 'game_page/game_timing_time_widget.dart';
import 'package:flutter_screenutil/size_extension.dart';


class GamePage extends StatefulWidget {
  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> with WidgetsBindingObserver,RouteAware,RouteObserverMixin {
  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_game_page");
    WidgetsBinding.instance.addObserver(this);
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
    Provider.of<GameModel>(context, listen: false).gameTimingModeModel.pause();
  }

  @override
  void didPopNext() {
    super.didPopNext();
    debugPrint("didPopNext");
    Provider.of<GameModel>(context, listen: false).gameTimingModeModel.start(context);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if(state == AppLifecycleState.inactive || state == AppLifecycleState.paused){
      Provider.of<GameModel>(context, listen: false).gameTimingModeModel.pause();
    }else if(state == AppLifecycleState.resumed){
      Provider.of<GameModel>(context, listen: false).gameTimingModeModel.start(context);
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
    final operateWidget = Stack(
      key: _globalKey,
      children: <Widget>[
        Positioned(
          left: 0,
          right: 0,
          bottom: 15.0.w + (bottomAdHeight),
          child: GameBottomOperateWidget(),
        ),
        Positioned(right: 14.w, top: 56.w, child: GameFollowTopBarWidget()),
        Positioned(
            left: 40.w,
            right: 40.w,
            top: 58.w,
            child: SafeArea(
              child: GameLevelTitleWidget(),
            )),
        Align(
          alignment: Alignment.topCenter,
          child: GameTopBarWidget(),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: GameTopCartoon(getBrandIndex: (){
            final model = Provider.of<GameModel>(context, listen: false);
            var index = 0;
            if (model.isGameStatusCorrect || model.gameProfile == null) {
              index = 0;
            } else {
              index = model.gameProfile.isScopeDetection ? 3 : 2;
            }
            return index;
          }, isGamePage: true,),
        ),
        Positioned(left: 45.w, right: MediaQuery.of(context).size.width / 4, top: 65.w, child: SafeArea(child: GameCartoonWidget())),
        Positioned(
            left: 38.w,
            top: 58.w,
            child: SafeArea(
              child: AreaTipSelector(),
            )),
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
        )
      ],
    );
    return Selector<GameModel, bool>(
      selector: (context, model) => model.normalLevelModel.isShowTutorial,
      builder: (_, isShowTutorial, child) => GamePen(
        child: Stack(
          fit: StackFit.expand,
          children: [
            GameContainer(),
            Selector<GameModel, bool>(
              selector: (context, model) => model.isGameStatusCorrect,
              builder: (context, isShow, child) => GameCongratulationsWidget(isShow),
            ),
            if (isShowTutorial) operateWidget,
            if (isShowTutorial) Overlay(key: LevelShowDialogHelper.overlayKey),
            PaintBoard(),
            GameHandTip(),
            if (!isShowTutorial) operateWidget,
            Align(
              alignment: Alignment.bottomCenter,
              child: GameAnswerTitleWidget(),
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
              child: Selector<GameModel, int>(
                builder: (_, hintCount, child) => GameHintChangeWidget(
                  "-1",
                  width: 79.w,
                  control: hintCount == 0 ? CustomAnimationControl.STOP : CustomAnimationControl.PLAY_FROM_START,
                ),
                selector: (_, model) => model.hintRecordCount,
              ),
            ),
            Positioned(
              right: 0,
              top: 65.5.w + 55.w,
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
                child: _Test(),
              ),
          ],
        ),
      ),
    );
  }
}

class _TimingModeView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        GameContainer(),
        Align(
          alignment: Alignment.topCenter,
          child: SafeArea(
            child: Container(
              height: 66.w,
              child: Stack(
                children: <Widget>[
                  Align(
                    alignment: Alignment(0.0, -0.1),
                    child: GameLevelTitle(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Test extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        child: Stack(
          children: <Widget>[
            IgnorePointer(
              child: Container(
                color: Colors.white.withOpacity(0.6),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Selector<GameTestModeModel, Uint8List>(
                      builder: (_, bytes, child) => bytes != null ? Image.memory(bytes) : Container(),
                      selector: (_, model) => model.detectImage,
                    ),
                    SizedBox(height: 10.w),
                    Selector<GameTestModeModel, Tuple2>(
                      builder: (_, tuple, child) => Text('answer: ${tuple.item1}'),
                      selector: (_, model) => Tuple2(model.answer, model.answer?.length),
                    ),
                    Selector<GameTestModeModel, Tuple2>(
                      builder: (_, tuple2, child) => ListView.separated(
                        itemBuilder: (_, index) => Row(
                          children: <Widget>[
                            Text(' ${index + 1} - '),
                            Expanded(child: Text('${tuple2.item1[index]['label']}')),
                            Expanded(child: Text('${tuple2.item1[index]['confidence']}')),
                          ],
                        ),
                        separatorBuilder: (_, index) => Divider(),
                        itemCount: tuple2.item1?.length ?? 0,
                        shrinkWrap: true,
                      ),
                      selector: (_, model) => Tuple2(model.resultList, model.resultList?.length),
                    ),
                    Selector<GameTestModeModel, bool>(
                      builder: (_, isContains, child) => isContains != null
                          ? Text(
                        'isContains: $isContains',
                        style: TextStyle(color: isContains ? Colors.green : Colors.red),
                      )
                          : Container(),
                      selector: (_, model) => model.isContains,
                    ),
                  ],
                ),
              ),
            ),
            //          Align(
            //            alignment: Alignment.topRight,
            //            child: RaisedButton(
            //              onPressed: () => Provider.of<GameModel>(context, listen: false).onDetectImage(3),
            //              child: Text('onDetect'),
            //            ),
            //          ),
          ],
        ),
      ),
    );
  }
}
