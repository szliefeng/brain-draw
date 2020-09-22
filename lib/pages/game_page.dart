import 'dart:math';
import 'dart:typed_data';

import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_test_mode_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/balls_page/unity_container.dart';
import 'package:bestBrain/pages/game_page/game_bottom_operate_widget.dart';
import 'package:bestBrain/pages/game_page/game_congratulations_widget.dart';
import 'package:bestBrain/pages/game_page/game_hint_change_widget.dart';
import 'package:bestBrain/pages/game_page/game_level_title_widget.dart';
import 'package:bestBrain/pages/game_page/game_more_than_people_widget.dart';
import 'package:bestBrain/pages/game_page/game_paint_board.dart';
import 'package:bestBrain/pages/game_page/game_pen_animation_widget.dart';
import 'package:bestBrain/pages/game_page/game_reward_label_widget.dart';
import 'package:bestBrain/pages/game_page/game_top_bar_widget.dart';
import 'package:bestBrain/utils/level_show_dialog_helper.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import '../model/provider/game_model/game_model.dart';
import 'game_page/child/game_normal_container.dart';
import 'game_page/game_draw_tip_widget.dart';
import 'game_page/game_hint_change_widget.dart';
import 'game_page/game_level_title_widget.dart';

class GamePage extends StatefulWidget {
  final String isBackHome;

  GamePage({this.isBackHome});

  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> with WidgetsBindingObserver {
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
  Widget build(BuildContext context) {
    Provider.of<PayModel>(context, listen: false).bindContext(context);
    Provider.of<AdMobModel>(context, listen: false).setContext(context);
    Provider.of<GameModel>(context, listen: false).isStartHome = widget.isBackHome;

    debugPrint("GamePage build");

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        resizeToAvoidBottomPadding: false,
        backgroundColor: Color(0xffF1F1F1),
        body: _BrainDrawMainWidget(isBackHome: widget.isBackHome),
      ),
    );
  }
}

class _BrainDrawMainWidget extends StatefulWidget {
  final String isBackHome;

  _BrainDrawMainWidget({this.isBackHome});

  @override
  __BrainDrawMainWidgetState createState() => __BrainDrawMainWidgetState();
}

class __BrainDrawMainWidgetState extends State<_BrainDrawMainWidget> {
  final _globalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    debugPrint("_BrainDrawMainWidget build");

    var operateWidget = Stack(
      key: _globalKey,
      children: <Widget>[
        Positioned(
          left: 0,
          right: 0,
          bottom: 10.0 + (Device.get().isTablet ? 100 : 50),
          child: GameBottomOperateWidget(),
        ),
        Positioned(
            left: 40,
            right: 40,
            top: 68,
            child: SafeArea(
              child: GameLevelTitleWidget(),
            )),
        Align(
          alignment: Alignment.topCenter,
          child: GameTopBarWidget(widget.isBackHome),
        ),
        Positioned(
          left: -38,
          top: 5,
          child: SafeArea(
            child: GameTopBarCartoon(),
          ),
        ),
        Positioned(left: 45, right: MediaQuery.of(context).size.width / 4, top: 65, child: SafeArea(child: GameCartoonWidget())),
        Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: EdgeInsets.only(top: 49),
            child: GameMoreThanPeopleWidget(),
          ),
        )
      ],
    );
    return Selector<GameModel, Tuple2>(
      selector: (context, model) => Tuple2(model.normalLevelModel.isShowTutorial, model.gameMode == normalMode),
      builder: (context, tuple, child) {
        bool isShowTutorial = tuple.item1;
        bool normalMode = tuple.item2;

        return Stack(
          fit: StackFit.expand,
          children: [
            SafeArea(
              child: Container(
                alignment: Alignment.center,
                margin: EdgeInsets.only(top: 90, bottom: min(100.0, MediaQuery.of(context).size.height / 7) + 10.0 + (Device.get().isTablet ? 100 : 50)),
                child: AnimatedSwitcher(
                  transitionBuilder: (child, transitions) {
                    return MySlideTransition(
                      child: child,
                      direction: AxisDirection.left,
                      position: transitions,
                    );
                  },
                  duration: Duration(milliseconds: 250),
                  child: normalMode ? GameNormalContainer() : UnityContainer(),
                ),
              ),
            ),
            GameCongratulationsWidget(),
            if (isShowTutorial) operateWidget,
            if (isShowTutorial) Overlay(key: LevelShowDialogHelper.overlayKey),
            if (normalMode) PaintBoard(),
            if (!isShowTutorial) operateWidget,
            Positioned(
              bottom: 23 + 79 + (Device.get().isTablet ? 100 : 50).toDouble(),
              left: (MediaQuery.of(context).size.width - 53 * 2) / 4 - 10,
              child: GameDrawTipWidget(),
            ),
            Positioned(bottom: 80 + (Device.get().isTablet ? 100 : 50).toDouble(), right: (MediaQuery.of(context).size.width - 79 * 2) / 4, child: GameHintChangeWidget()),
            GamePenAnimationWidget(),
            Positioned(
              right: 0,
              top: 64.0 + 35,
              child: Selector<RemoteConfigModel, bool>(selector: (context, model) => model.isShowLabel, builder: (context, isShowLabel, child) => GameRewardLabelWidget()),
            ),
            if (TEST_DETECT)
              Align(
                alignment: Alignment.topCenter,
                child: _Test(),
              ),
          ],
        );
      },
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
                    SizedBox(height: 10),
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
