import 'package:bestBrain/config/notification_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_next_level_coin_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class GameNextLevelBottom extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GameNextLevelCoinModel()),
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
  AnimationController _controller;

  SequenceAnimation _sequenceAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && Provider.of<GameModel>(context, listen: false).gameMode == normalMode) {
        NotificationConfig.instance.showTutorialNotification(context, level: Provider.of<GameModel>(context, listen: false).customsPass + 1);
      }
    });

    _sequenceAnimation = SequenceAnimationBuilder()
        //初始值
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 0),
          from: Duration.zero,
          to: const Duration(milliseconds: 1),
          tag: 'bingo_scale',
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, convertTableWidth(context, 50)), end: Offset(0, convertTableWidth(context, 50))),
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
          animatable: Tween<Offset>(begin: Offset(0, convertTableWidth(context, 70)), end: Offset(0, convertTableWidth(context, 70))),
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
          animatable: Tween<Offset>(begin: Offset(0, convertTableWidth(context, 50)), end: Offset.zero),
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
          animatable: Tween<Offset>(begin: Offset.zero, end: Offset(0, -convertTableWidth(context, 70))),
          from: const Duration(milliseconds: 2800),
          to: const Duration(milliseconds: 3050),
          tag: 'coin_offset',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, convertTableWidth(context, 70)), end: Offset.zero),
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
      height: convertTableWidth(context, 250),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            bottom: convertTableWidth(context, 135),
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
                SizedBox(width: convertTableWidth(context, 15)),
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
      height: convertTableWidth(context, 85),
      width: convertTableWidth(context, 288),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcBingoBg)),
      ),
      alignment: Alignment.center,
      child: StrokeTextWidget(
        text: S.of(context).bingo,
        fontWeight: FontWeight.bold,
        fontSize: convertTableWidth(context, 28),
      ),
    );
  }
}

class _Share extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
      builder: (_, visible, child) => Visibility(
        visible: visible,
        child: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () => Provider.of<GameModel>(context, listen: false).onShare(context),
          child: Image.asset(
            R.assetsImagesGameShare,
            width: convertTableWidth(context, 111),
          ),
        ),
      ),
      selector: (_, model) => model.gameMode != ballsMode,
    );
  }
}

class _Next extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        FeedbackUtil.click();
        Provider.of<GameModel>(context, listen: false).nextLevel(ad: true);
      },
      child: Image.asset(
        R.assetsImagesNextLevel,
        width: convertTableWidth(context, 111),
      ),
    );
  }
}

class _CoinText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: convertTableWidth(context, 157),
      height: convertTableWidth(context, 51),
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
            width: convertTableWidth(context, 34),
          ),
          SizedBox(width: convertTableWidth(context, 15)),
          Transform.scale(
            scale: 1.8,
            child: Selector<GameNextLevelCoinModel, int>(
              builder: (_, coin, child) => StrokeTextWidget(
                text: '+$coin',
                fontSize: convertTableWidth(context, 24),
                secondColor: HexColor('#F7CC4D'),
                strokeWidth: 2 / 1.8,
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

        return InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () => Provider.of<GameNextLevelCoinModel>(context, listen: false).logic.onAd(),
          child: Container(
            width: convertTableWidth(context, 236),
            height: convertTableWidth(context, 62),
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(R.assetsImagesIcGameAdCoinBg)),
            ),
            padding: EdgeInsets.only(left: convertTableWidth(context, 145)),
            margin: EdgeInsets.only(top: convertTableWidth(context, 10)),
            alignment: Alignment.centerLeft,
            child: Text(
              'x$scale',
              style: TextStyle(fontSize: convertTableWidth(context, 40), fontWeight: FontWeight.bold, fontFamily: 'baloob'),
            ),
          ),
        );
      },
      selector: (_, model) => Tuple2(model.scale, model.showAdButton),
    );
  }
}
