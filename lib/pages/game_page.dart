import 'package:audioplayers/audioplayers.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_bottom_operate_widget.dart';
import 'package:bestBrain/pages/game_page/game_congratulations_widget.dart';
import 'package:bestBrain/pages/game_page/game_draw_tip_widget.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/pages/game_page/game_pen_animation_widget.dart';
import 'package:bestBrain/pages/game_page/game_top_bar_widget.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/delay_show_box.dart';
import 'package:bestBrain/widgets/hand_tip_widget.dart';
import 'package:flutter/material.dart';

import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';

import 'package:bestBrain/pages/game_page/game_paint_board.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';

class GamePage extends StatefulWidget {
  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> with WidgetsBindingObserver {
  AudioPlayer _player;

  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_game_page");
    WidgetsBinding.instance.addObserver(this);
    MusicPlayUtil.playBackgroundMusic(context).then((player) {
      umengEvent(name: "play_game_music");
      _player = player;
    });
  }

  @override
  void dispose() {
    _player?.release();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    debugPrint("state --> $state");
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      _player?.pause();
    } else if (state == AppLifecycleState.resumed) {
      _player?.resume();
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Provider.of<GameModel>(context, listen: false).failLevelDotEvent();
        return true;
      },
      child: Scaffold(
        resizeToAvoidBottomPadding: false,
        backgroundColor: Color(0xffF1F1F1),
        body: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Column(
                children: <Widget>[
                  SizedBox(height: 69),
                  Expanded(
                    flex: 1,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: AspectRatio(
                              aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: GameMaterialViewWidget(),
                                  ),
                                  Align(
                                    alignment: Alignment(0.8, 0.1),
                                    child: Selector<GameModel, bool>(
                                        selector: (context, model) =>
                                            model.customsPass == 0 && !model.isGameStatusCorrect,
                                        builder: (context, isShow, child) => isShow
                                            ? DelayShowBox(
                                                child: HandTipWidget(),
                                                delay: Duration(milliseconds: 500),
                                              )
                                            : Container()),
                                  ),
                                ],
                              )),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 130),
                  SizedBox(height: Device.get().isTablet ? 100 : 50)
                ],
              ),
              Selector<GameModel, bool>(
                  selector: (context, model) => model.isGameStatusCorrect,
                  builder: (context, isShow, child) => GameCongratulationsWidget()),
              Positioned.fill(
                child: PaintBoard(),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: GameTopBarWidget(),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 10.0 + (Device.get().isTablet ? 100 : 50),
                child: GameBottomOperateWidget(),
              ),
              Positioned(
                bottom: 23 + 79 + (Device.get().isTablet ? 100 : 50).toDouble(),
                left: (MediaQuery.of(context).size.width - 53 * 2) / 4 - 10,
                child: GameDrawTipWidget(),
              ),
              GamePenAnimationWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
