import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/widgets/ad_show_point_mixin.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GameRewardLabelWidget extends StatefulWidget {
  @override
  _GameRewardLabelWidgetState createState() => _GameRewardLabelWidgetState();
}

class _GameRewardLabelWidgetState extends State<GameRewardLabelWidget> with AnimationMixin {
late   AnimationController _controller;
late   Animation<Offset> _animation;
late   CurvedAnimation _curvedAnimation;

  @override
  void initState() {
    super.initState();
    _controller = createController();
    _curvedAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeInOutBack);
    _animation = Tween(begin: Offset(108.w, 0), end: Offset(10.w, 0)).animate(_curvedAnimation);
    _controller.play(duration: Duration(milliseconds: 500));
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<RemoteConfigModel>(context, listen: false);

    return SafeArea(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) => Transform.translate(offset: _animation.value, child: child),
        child: AdShowPointWidget(
          adType: '激励',
          adPosition: '道具_游戏右侧边栏激励广告奖励灯泡',
          child: GestureDetector(
            onTap: () async {
              FeedbackUtil.click();
              var bool = await showRewarded(context, '道具_游戏右侧边栏激励广告奖励灯泡', gameMode: Provider.of<GameModel>(context, listen: false).gameMode);
              if (bool) {
                umengEvent(name: "get_reward_label");
                Provider.of<PlayerModel>(context, listen: false).logic.addLight(model.rewardCount, method: '右上角弹出激励广告标签奖励');
                model.cancel();
              }
            },
            child: Container(
              width: 113.w,
              height: 49.w,
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesRewardLabelBg))),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SizedBox(width: 9.w),
                  SizedBox(
                    width: 37.w,
                    height: 35.w,
                    child: FlareActor(
                      "assets/animations/reawrd_label_tv.flr",
                      fit: BoxFit.contain,
                      animation: "1",
                      antialias: true,
                      alignment: Alignment.center,
                      callback: (name) async {
                        if (name == '1') {
                          await _controller.playReverse(duration: Duration(milliseconds: 500));
                          model.cancel();
                        }
                      },
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Image.asset(R.assetsImagesRewardLabelLight, width: 19.w),
                  Text(
                    "+${model.rewardCount}",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black, fontSize: 18.sp, fontFamily: "baloob"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
