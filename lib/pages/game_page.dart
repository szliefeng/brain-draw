import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/remove_ad_dialog.dart';
import 'package:bestBrain/dialog/skip_dialog.dart';
import 'package:bestBrain/dialog/store_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_bottom_operate_widget.dart';
import 'package:bestBrain/pages/game_page/game_congratulations_widget.dart';
import 'package:bestBrain/pages/game_page/game_draw_tip_widget.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/pages/game_page/game_pen_animation_widget.dart';
import 'package:bestBrain/pages/game_page/game_store_widget.dart';
import 'package:bestBrain/pages/game_page/game_top_bar_widget.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/delay_show_box.dart';
import 'package:bestBrain/widgets/flare_view.dart';
import 'package:bestBrain/widgets/hand_tip_widget.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';

import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:flutter_umplus/flutter_umplus.dart';
import 'package:provider/provider.dart';

import 'package:bestBrain/widgets/paint_board.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/paint_board_model.dart';
import 'package:bestBrain/r.dart';

import '../model/provider/game_model/game_model.dart';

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
//              Positioned(
//                bottom: 23 + 79 + (Device.get().isTablet ? 100 : 50).toDouble(),
//                right: (MediaQuery.of(context).size.width - 53 * 2) / 4,
//                child: GameHintTipWidget(),
//              ),
              Positioned(
                bottom: 23 + 79 + (Device.get().isTablet ? 100 : 50).toDouble(),
                left: (MediaQuery.of(context).size.width - 53 * 2) / 4 - 10,
                child: GameDrawTipWidget(),
              ),
              GamePenAnimationWidget(),
              if (TEST_DETECT)
                Align(
                  alignment: Alignment.topCenter,
                  child: _Test(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Test extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        children: <Widget>[
          IgnorePointer(
            child: Container(
              color: Colors.white.withOpacity(0.8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Selector<GameModel, Uint8List>(
                    builder: (_, bytes, child) => bytes != null ? Image.memory(bytes) : Container(),
                    selector: (_, model) => model.detectImage,
                  ),
                  SizedBox(height: 10),
                  Selector<GameModel, List>(
                    builder: (_, answer, child) => Text('answer: $answer'),
                    selector: (_, model) => model.answer,
                  ),
                  Selector<GameModel, List>(
                    builder: (_, result, child) => ListView.separated(
                      itemBuilder: (_, index) => Row(
                        children: <Widget>[
                          Expanded(child: Text('${result[index]['label']}')),
                          Expanded(child: Text('${result[index]['confidence']}')),
                        ],
                      ),
                      separatorBuilder: (_, index) => Divider(),
                      itemCount: result?.length ?? 0,
                      shrinkWrap: true,
                    ),
                    selector: (_, model) => model.resultList,
                  ),
                  Selector<GameModel, bool>(
                    builder: (_, isContains, child) => isContains != null ? Text(
                      'isContains: $isContains',
                      style: TextStyle(color: isContains ? Colors.green : Colors.red),
                    ): Container(),
                    selector: (_, model) => model.isContains,
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: RaisedButton(
              onPressed: () => Provider.of<GameModel>(context, listen: false).onDetectImage(3),
              child: Text('onDetect'),
            ),
          ),
        ],
      ),
    );
  }
}
