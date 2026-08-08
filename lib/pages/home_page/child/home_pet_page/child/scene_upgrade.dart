import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/pages/game_page/child/game_congratulations_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/shadow_image_widget.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

import 'mark_tag.dart';

class SceneUpgrade extends StatefulWidget {
  @override
  _SceneUpgradeState createState() => _SceneUpgradeState();
}

class _SceneUpgradeState extends State<SceneUpgrade> with RouteAware, RouteObserverMixin {

  bool _isClick = false;

  @override
  void didPopNext() {
    super.didPopNext();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: (){
        Provider.of<HomePetModel>(context, listen: false).logic.onSceneUpgrade();
        setState(() {
          _isClick = true;
        });
      },
      child: Container(
        width: 63.w,
        height: 63.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcUpgradeScene)),
            boxShadow: [BoxShadow(color: Color(0x4D515D74), offset: Offset(0.0, 10), blurRadius: 15, spreadRadius: 1)]
        ),
        child: Stack(
          children: <Widget>[
            Align(
              alignment: Alignment(0, -0.44),
              child: _Level(),
            ),
            Align(
              alignment: Alignment(0, 0.68),
              child: _Coin(),
            ),
            Visibility(
              visible: !_isClick,
              child: Positioned(
                top: 0,
                right: 3.w,
                child: _RedPoint(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RedPoint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector2<PlayerModel, HomeSceneModel, bool>(
      builder: (_, isShow, child) => isShow ? MarkTag(child: Image.asset(R.assetsImagesIcHomeChristmasTag, width: 20.w, height: 20.w)) : SizedBox.shrink(),
      selector: (_, playerModel, homeSceneModel) {
        var upgradeScene = homeSceneModel.upgradeScene;
        return upgradeScene != null && playerModel.coin >= upgradeScene.coin;
      },
    );
  }
}

class _Level extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeSceneModel, int>(
      builder: (_, level, child) => StrokeTextWidget(
        text: '$level',
        fontSize: 14.sp,
        strokeWidth: 3.w,
      ),
      selector: (_, model) => model.upgradeScene?.level ?? 0,
    );
  }
}

class _Coin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeSceneModel, int>(
      builder: (_, coin, child) => Text(
        '$coin',
        style: TextStyle(fontSize: 12.sp, fontFamily: 'baloob'),
      ),
      selector: (_, model) => model.upgradeScene?.coin ?? 0,
    );
  }
}

class SceneUpgradeCongratulation extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomePetModel, bool>(
      builder: (_, isShow, child) => GameCongratulationsWidget(
        isShow,
        onDismiss: () => Provider.of<HomePetModel>(context, listen: false).logic.upgradeFinish(),
      ),
      selector: (_, model) => model.isUpgrade,
    );
  }
}

class SceneMax extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () => Provider.of<HomePetModel>(context, listen: false).logic.onSceneMax(),
      child: Container(
        width: 63.w,
        height: 63.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcFullLevelScene)),
            boxShadow: [BoxShadow(color: Color(0x4D515D74), offset: Offset(0.0, 10), blurRadius: 15, spreadRadius: 1)]
        ),
        alignment: Alignment(0.0,-0.2),
        child: StrokeTextWidget(
          text: '20',
          fontSize: 16.sp,
          strokeWidth: 3.w,
        ),
      ),
    );
  }
}

class SceneLock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: ()=> Provider.of<HomePetModel>(context, listen: false).logic.onSceneNoComplete(),
      child: Container(
        width: 63.w,
        height: 63.w,
        child: ShadowImage(
          image: R.assetsImagesIcSceneLockScene,
        ),
      ),
    );
  }
}
