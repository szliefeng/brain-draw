import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/flare_view.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';

class GameRewardLabelWidget extends StatefulWidget {
  @override
  _GameRewardLabelWidgetState createState() => _GameRewardLabelWidgetState();
}

class _GameRewardLabelWidgetState extends State<GameRewardLabelWidget> with AnimationMixin {
  AnimationController _controller;
  Animation<Offset> _animation;
  CurvedAnimation _curvedAnimation;

  FlareControls _controls;

  @override
  void initState() {
    super.initState();
    _controller = createController();
    _controls = FlareControls();
    _curvedAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeInOutBack);
    _animation = Tween(begin: Offset(108, 0), end: Offset(10, 0)).animate(_curvedAnimation);
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<RemoteConfigModel>(context, listen: false);
    if (model.isShowLabel) {
      _controller.play(duration: Duration(milliseconds: 500));
      _controls.play("1");
    } else {
      _controller.playReverse(duration: Duration(milliseconds: 500));
    }

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) => Transform.translate(offset: _animation.value, child: child),
      child: GestureDetector(
        onTap: () async {
          MusicPlayUtil.playButtonMusic(context);
          var bool = await showRewarded(context);
          if (bool) {
            umengEvent(name: "get_reward_label");
            Provider.of<PlayerModel>(context, listen: false).logic.addLight(model.rewardCount);
            model.cancel();
          }
        },
        child: Container(
          width: 108,
          height: 49,
          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesRewardLabelBg))),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(width: 9),
              SizedBox(
                width: 37,
                height: 35,
                child: FlareActor(
                  "assets/animations/reawrd_label_tv.flr",
                  fit: BoxFit.contain,
                  animation: "1",
                  antialias: false,
                  alignment: Alignment.center,
                  controller: _controls,
                ),
              ),
              SizedBox(width: 6),
              Image.asset(R.assetsImagesRewardLabelLight, width: 19, height: 26),
              Expanded(
                child: Text(
                  "+${model.rewardCount}",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black, fontSize: 18, fontFamily: "baloob"),
                ),
              ),
              SizedBox(width: 10)
            ],
          ),
        ),
      ),
    );
  }
}
