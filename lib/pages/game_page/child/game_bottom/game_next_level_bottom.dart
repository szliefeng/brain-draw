import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_next_level_coin_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/widgets/ad_show_point_mixin.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:bestBrain/utils/hex_color.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GameNextLevelBottom extends StatelessWidget {
  final bool isNewLevel;

  GameNextLevelBottom(this.isNewLevel);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GameNextLevelCoinModel(isNewLevel)),
      ],
      child: _GameNextLevelBottom(),
    );
  }
}

class _GameNextLevelBottom extends StatefulWidget {
  @override
  __GameNextLevelBottomState createState() => __GameNextLevelBottomState();
}

class __GameNextLevelBottomState extends State<_GameNextLevelBottom> with SingleTickerProviderStateMixin {
late   AnimationController _controller;

late   SequenceAnimation _sequenceAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);

    _sequenceAnimation = SequenceAnimationBuilder()
        //初始值
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 0),
          from: Duration.zero,
          to: const Duration(milliseconds: 1),
          tag: 'bingo_scale',
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, 50.tws_1_5), end: Offset(0, 50.tws_1_5)),
          from: Duration.zero,
          to: const Duration(milliseconds: 1),
          tag: 'coin_offset',
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 0),
          from: Duration.zero,
          to: const Duration(milliseconds: 1),
          tag: 'coin_opacity',
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, 70.tws_1_5), end: Offset(0, 70.tws_1_5)),
          from: Duration.zero,
          to: const Duration(milliseconds: 1),
          tag: 'next_offset',
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 0),
          from: Duration.zero,
          to: const Duration(milliseconds: 1),
          tag: 'next_opacity',
        )
        //显示bingo和金币
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1),
          from: const Duration(milliseconds: 500),
          to: const Duration(milliseconds: 1300),
          tag: 'bingo_scale',
          curve: ElasticOutCurve(0.8),
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, 50.tws_1_5), end: Offset.zero),
          from: const Duration(milliseconds: 1400),
          to: const Duration(milliseconds: 2200),
          tag: 'coin_offset',
          curve: ElasticOutCurve(0.8),
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1),
          from: const Duration(milliseconds: 1400),
          to: const Duration(milliseconds: 2200),
          tag: 'coin_opacity',
          curve: Curves.ease,
        )
        //显示下一关和分享按钮
        .addAnimatable(
          animatable: Tween<double>(begin: 1, end: 0),
          from: const Duration(milliseconds: 2800),
          to: const Duration(milliseconds: 3050),
          tag: 'bingo_scale',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset.zero, end: Offset(0, -70.tws_1_5)),
          from: const Duration(milliseconds: 2800),
          to: const Duration(milliseconds: 3050),
          tag: 'coin_offset',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, 70.tws_1_5), end: Offset.zero),
          from: const Duration(milliseconds: 2800),
          to: const Duration(milliseconds: 3050),
          tag: 'next_offset',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1),
          from: const Duration(milliseconds: 2800),
          to: const Duration(milliseconds: 3050),
          tag: 'next_opacity',
          curve: Curves.ease,
        )
        .animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<GameNextLevelCoinModel>(context, listen: false).setContext(context);

    return Container(
      height: 250.tws_1_5,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            bottom: 135.tws_1_5,
            child: AnimatedBuilder(
              animation: _sequenceAnimation['bingo_scale'],
              builder: (_, child) => Transform.scale(
                scale: _sequenceAnimation['bingo_scale']?.value,
                child: child,
              ),
              child: _Bingo(),
            ),
          ),
          AnimatedBuilder(
            animation: _sequenceAnimation['next_offset'],
            builder: (_, child) => Transform.translate(
              offset: _sequenceAnimation['next_offset']?.value,
              child: Opacity(
                opacity: _sequenceAnimation['next_opacity']?.value,
                child: child,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Share(),
                SizedBox(width: 15.tws_1_5),
                _Next(),
              ],
            ),
          ),
          AnimatedBuilder(
            animation: _sequenceAnimation['coin_offset'],
            builder: (_, child) => Transform.translate(
              offset: _sequenceAnimation['coin_offset']?.value,
              child: Opacity(
                opacity: _sequenceAnimation['coin_opacity']?.value,
                child: child,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                _CoinText(),
                _CoinAd(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Bingo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85.tws_1_5,
      width: 288.tws_1_5,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcBingoBg)),
      ),
      alignment: Alignment.center,
      child: StrokeTextWidget(
        text: S.of(context).bingo,
        fontWeight: FontWeight.bold,
        fontSize: 28.sp,
      ),
    );
  }
}

class _Share extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => Provider.of<GameModel>(context, listen: false).onShare(context),
      child: Image.asset(
        R.assetsImagesGameShare,
        width: 111.tws_1_5,
      ),
    );
  }
}

class _Next extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AdShowPointWidget(
      adType: '插屏',
      adPosition: '内容_游戏下一关',
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () {
          FeedbackUtil.click();
          Provider.of<GameModel>(context, listen: false).nextLevel();
        },
        child: Image.asset(
          R.assetsImagesNextLevel,
          width: 111.tws_1_5,
        ),
      ),
    );
  }
}

class _CoinText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 157.tws_1_5,
      height: 51.tws_1_5,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.black.withOpacity(0),
            Colors.black.withOpacity(0.15),
            Colors.black.withOpacity(0.2),
            Colors.black.withOpacity(0.15),
            Colors.black.withOpacity(0),
          ],
        ),
        color: Colors.white.withOpacity(0.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Image.asset(
            R.assetsImagesIcGameCoin,
            width: 34.tws_1_5,
          ),
          SizedBox(width: 5.tws_1_5),
          Transform.scale(
            scale: 1.8,
            alignment: Alignment.centerLeft,
            child: Selector<GameNextLevelCoinModel, int>(
              builder: (_, coin, child) => StrokeTextWidget(
                text: '+$coin',
                fontSize: 20.sp,
                secondColor: HexColor('#F7CC4D'),
                strokeWidth: (2 / 1.8).w,
              ),
              selector: (_, model) => model.coin,
            ),
          ),
        ],
      ),
    );
  }
}

class _CoinAd extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameNextLevelCoinModel, Tuple2>(
      builder: (_, tuple, child) {
        var scale = tuple.item1;
        var showAdButton = tuple.item2;

        if (!showAdButton) return SizedBox.shrink();

        return AdShowPointWidget(
          adType: '激励',
          adPosition: '物品_下一关金币翻倍',
          child: InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () => Provider.of<GameNextLevelCoinModel>(context, listen: false).logic.onAd(gameMode: Provider.of<GameModel>(context,listen: false).gameMode),
            child: Container(
              width: 236.tws_1_5,
              height: 62.tws_1_5,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(R.assetsImagesIcGameAdCoinBg)),
              ),
              padding: EdgeInsets.only(left: 145.tws_1_5),
              margin: EdgeInsets.only(top: 10.tws_1_5),
              alignment: Alignment.centerLeft,
              child: Text(
                'x$scale',
                style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold, fontFamily: 'baloob'),
              ),
            ),
          ),
        );
      },
      selector: (_, model) => Tuple2(model.scale, model.showAdButton),
    );
  }
}
