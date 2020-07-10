import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/skip_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/delay_show_box.dart';
import 'package:bestBrain/widgets/flare_view.dart';
import 'package:bestBrain/widgets/rebound_scale_anim.dart';
import 'package:bestBrain/widgets/rebound_translate_anim.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameBottomOperateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      child: Selector<GameModel, GameStatus>(
        selector: (context, model) => model.gameStatus,
        builder: (context, gameStatus, child) => gameStatus == GameStatus.correct
            ? _NextLevelWidget()
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ClearWidget(),
                  Selector<GameModel, String>(
                      selector: (context, model) => model.lightAnimationName(),
                      builder: (context, gameStatus, child) => _HintWidget()),
                ],
              ),
      ),
    );
  }
}

class _NextLevelWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Column(
        children: [
          ReboundScaleAnim(
            beginDuration: const Duration(milliseconds: 1000),
            scaleDuration: const Duration(milliseconds: 800),
            child: Image.asset(R.assetsImagesGameBingo, width: 145, height: 31),
          ),
          SizedBox(height: 10),
          ReboundTranslationAnim(
            beginDuration: const Duration(milliseconds: 1000),
            beginOffset: const Offset(0, 50),
            offsetDuration: const Duration(milliseconds: 800),
            opacityDuration: const Duration(milliseconds: 600),
            period: 1.2,
            child: ClickScaleWidget(
                onTap: () async {
                  MusicPlayUtil.playButtonMusic(context);
                  await showInterstitialFuture(context);
                  Provider.of<GameModel>(context, listen: false).nextLevel(context);
                },
                scale: 0.9,
                width: 145,
                height: 74,
                child: Image.asset(R.assetsImagesNextLevel)),
          ),
        ],
      ),
    );
  }
}

class _ClearWidget extends StatefulWidget {
  @override
  _ClearWidgetState createState() => _ClearWidgetState();
}

class _ClearWidgetState extends State<_ClearWidget> {
  FlareControls _controls;

  @override
  void initState() {
    super.initState();
    _controls = FlareControls();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        MusicPlayUtil.playButtonMusic(context);
        Provider.of<GameModel>(context, listen: false)
          ..gameStatus = GameStatus.normal
          ..onClear();
        _controls.play("xiangpica", mixSeconds: 0.0);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 79,
            width: 79,
            child: FlareView(
              "assets/animations/xiangpica.flr",
              controls: _controls,
            ),
          ),
          DelayShowBox(
            child: Text(
              S.of(context).game_clear,
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: getFontWeight(context),
                  fontFamily: getFamilyName(context)),
            ),
            time: Duration(milliseconds: 100),
            delay: Duration(milliseconds: 50),
          )
        ],
      ),
    );
  }
}

class _HintWidget extends StatefulWidget {
  @override
  _HintWidgetState createState() => _HintWidgetState();
}

class _HintWidgetState extends State<_HintWidget> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 400));
    _animation = Tween(begin: -8.0, end: 8.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("_HintWidget");
    var model = Provider.of<GameModel>(context, listen: false);
    if (model.gameStatus == GameStatus.error) {
      _controller.repeat(reverse: true);
    } else {
      _controller.reset();
    }
    return GestureDetector(
      onTap: () async {
        MusicPlayUtil.playButtonMusic(context);
        var bool = await model.usingTips(context);
        if (!bool) {
          return;
        }
      },
      child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) => Transform.translate(
                offset: Offset(_animation.value, 0),
                child: child,
              ),child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 79,
                width: 79,
                child: FlareView(
                  "assets/animations/light_bulb.flr",
                  fit: BoxFit.contain,
                  nextPlayAnimationName: model.lightAnimationName(),
                ),
              ),
              DelayShowBox(
                child: Text(
                  model.lightAnimationName() == "Switch" ? S.of(context).skip : S.of(context).game_hint,
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: getFontWeight(context),
                      fontFamily: getFamilyName(context)),
                ),
                time: Duration(milliseconds: 100),
                delay: Duration(milliseconds: 50),
              )
            ],
          ),
          Positioned(
            top: 40,
            right: 16,
            child: Selector<GlobalModel, int>(
              selector: (context, model) => model.tipCount,
              builder: (context, tipCount, child) => AnimatedOpacity(
                  opacity: tipCount == 0 ? 1.0 : 0.0,
                  duration: Duration(milliseconds: 300),
                  child: Image.asset(R.assetsImagesGameAddHint, width: 26, height: 26)),
            ),
          ),
        ],
      ),),
    );
  }
}
