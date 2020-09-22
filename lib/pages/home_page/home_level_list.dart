import 'dart:math';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/level_list_model.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/widgets/over_scroll_behavior.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:simple_animations/simple_animations.dart';

class LevelListWidget extends StatefulWidget {
  @override
  _LevelListWidgetState createState() => _LevelListWidgetState();
}

class _LevelListWidgetState extends State<LevelListWidget>
    with RouteAware, RouteObserverMixin, AutomaticKeepAliveClientMixin {
  @override
  void didPopNext() {
    Provider.of<LevelListModel>(context, listen: false).initData(false);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LevelListModel>(
      builder: (context, model, child) => Container(
        constraints: BoxConstraints(maxWidth: 300 * 1.2),
        child: NotificationListener<ScrollNotification>(
            onNotification: (scrollNotification) {
              if (scrollNotification.runtimeType == ScrollUpdateNotification) {
                var delta = (scrollNotification as ScrollUpdateNotification).scrollDelta;
                if (delta < 0 && delta.abs() > 1 && model.isGoJump) {
                  Provider.of<HomeModel>(context, listen: false).setShrinkageTopBar(false);
                } else if (delta > 0 && delta.abs() > 1 && model.isGoJump) {
                  Provider.of<HomeModel>(context, listen: false).setShrinkageTopBar(true);
                }
              } else if (scrollNotification.runtimeType == OverscrollNotification) {
                var overscroll = (scrollNotification as OverscrollNotification).overscroll;
                if (overscroll < 0 && overscroll.abs() > 1) {
                  Provider.of<HomeModel>(context, listen: false).setShrinkageTopBar(false);
                }
              }
              return true;
            },
            child: LevelGridList()),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class LevelGridList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OverScroll(
      child: GridView.builder(
        itemCount: gameNormalList.length,
        physics: ClampingScrollPhysics(),
        controller: Provider.of<LevelListModel>(context, listen: false).controller,
        padding: EdgeInsets.only(left: 27, right: 16, bottom: min(95, MediaQuery.of(context).size.height / 6) + 60.0),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 13, childAspectRatio: 100 / 86),
        itemBuilder: (context, index) => InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () {
              Provider.of<LevelListModel>(context, listen: false).clickLevelItem(index);
            },
            child: LevelItem(index)),
      ),
    );
  }
}

class LevelItem extends StatelessWidget {
  final int index;

  const LevelItem(this.index);

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<LevelListModel>(context, listen: false);
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Align(
          alignment: Alignment.topLeft,
          child: FractionallySizedBox(
              widthFactor: 90 / 100,
              heightFactor: 82 / 86,
              child: Image.asset(
                R.assetsImagesLevelListLock,
                fit: BoxFit.contain,
              )),
        ),
        if (index <= model.customPass)
          Align(
            alignment: Alignment.bottomRight,
            child: FractionallySizedBox(
              widthFactor: 39 / 100,
              heightFactor: 39 / 86,
              child: index == model.customPass
                  ? LevelItemMark(width: 39)
                  : Image.asset(
                      R.assetsImagesLevelListTick,
                      width: 39,
                      height: 39,
                    ),
            ),
          ),
        Align(alignment: Alignment(-0.12, 0.0), child: model.getLevelItemBg(index)),
      ],
    );
  }
}

enum MarkTween { angle }

class LevelItemMark extends StatefulWidget {
  final double width;

  const LevelItemMark({this.width}) : assert(width > 0);

  @override
  _LevelItemMarkState createState() => _LevelItemMarkState();
}

class _LevelItemMarkState extends State<LevelItemMark> {
  final _tween = MultiTween<MarkTween>();

  CustomAnimationControl control = CustomAnimationControl.STOP;

  @override
  void initState() {
    super.initState();

    var offsetAngle = pi / 12;
    var offsetDuration = const Duration(milliseconds: 100);

    _tween.add(MarkTween.angle, Tween(begin: 0.0, end: offsetAngle), offsetDuration);
    _tween.add(MarkTween.angle, Tween(begin: offsetAngle, end: 0.0), offsetDuration);
    _tween.add(MarkTween.angle, Tween(begin: 0.0, end: offsetAngle), offsetDuration);
    _tween.add(MarkTween.angle, Tween(begin: offsetAngle, end: 0.0), offsetDuration);

    _tween.add(MarkTween.angle, Tween(begin: 0.0, end: 0.0), Duration(milliseconds: 1500));
  }

  @override
  Widget build(BuildContext context) {
    return LoopAnimation<MultiTweenValues<MarkTween>>(
        duration: _tween.duration,
        tween: _tween,
        builder: (context, child, value) => Transform.rotate(
            angle: value.get(MarkTween.angle),
            alignment: Alignment(0.0, 0.7),
            child: Image.asset(R.assetsImagesLevelListMark, width: widget.width, height: widget.width)));
  }
}
