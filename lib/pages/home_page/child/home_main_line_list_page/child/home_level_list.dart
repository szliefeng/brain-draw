import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/level_list_model.dart';
import 'package:bestBrain/model/provider/home_main_line_list_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:bestBrain/widgets/over_scroll_behavior.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:flutter_screenutil/size_extension.dart';

class LevelListWidget extends StatefulWidget {
  @override
  _LevelListWidgetState createState() => _LevelListWidgetState();
}

class _LevelListWidgetState extends State<LevelListWidget> with RouteAware, RouteObserverMixin, AutomaticKeepAliveClientMixin {
  ScrollController _controller;
  LevelListModel _model;

  @override
  void initState() {
    super.initState();

    _controller = ScrollController();
    _model = Provider.of<LevelListModel>(context, listen: false)..setScrollController(_controller);
  }

  @override
  void dispose() {
    _controller?.dispose();
    _model.setScrollController(null);
    super.dispose();
  }

  @override
  void didPopNext() {
    Provider.of<LevelListModel>(context, listen: false).logic.onUpdate();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    var model = Provider.of<LevelListModel>(context, listen: false)..setContext(context);

    return Container(
      key: model.globalKey,
      width: 360.tws_1_5,
      child: NotificationListener<ScrollNotification>(
        onNotification: (scrollNotification) {
          if (scrollNotification.runtimeType == ScrollUpdateNotification) {
            var delta = (scrollNotification as ScrollUpdateNotification).scrollDelta;
            if (delta < 0 && delta.abs() > 1 && model.isGoJump) {
              Provider.of<HomeMainLineListModel>(context, listen: false).logic.setShrinkageTopBar(false);
            } else if (delta > 0 && delta.abs() > 1 && model.isGoJump) {
              Provider.of<HomeMainLineListModel>(context, listen: false).logic.setShrinkageTopBar(true);
            }
          } else if (scrollNotification.runtimeType == OverscrollNotification) {
            var overscroll = (scrollNotification as OverscrollNotification).overscroll;
            if (overscroll < 0 && overscroll.abs() > 1) {
              Provider.of<HomeMainLineListModel>(context, listen: false).logic.setShrinkageTopBar(false);
            }
          }
          return true;
        },
        child: OverScroll(
          child: GridView.builder(
            itemCount: gameNormalList.length,
            physics: ClampingScrollPhysics(),
            controller: _controller,
            padding: EdgeInsets.only(left: 27.tws_1_5, right: 16.tws_1_5, top: 10.tws_1_5, bottom: 80.w),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 10.tws_1_5, mainAxisSpacing: 13.tws_1_5, childAspectRatio: 100 / 86),
            itemBuilder: (context, index) => Selector<LevelListModel, int>(
              builder: (_, customPass, child) => customPass == index ? CurrentLevelItem(index) : LevelItem(index, customPass),
              selector: (_, model) => model.customPass,
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class LevelItem extends StatelessWidget {
  final int index;
  final int customPass;

  const LevelItem(this.index, this.customPass);

  @override
  Widget build(BuildContext context) {
    return Selector<LevelListModel, int>(
      builder: (context, customPass, child) => InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () => Provider.of<LevelListModel>(context, listen: false).logic.clickLevelItem(index),
        child: Stack(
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
            if (index <= customPass)
              Align(
                alignment: Alignment.bottomRight,
                child: FractionallySizedBox(
                  widthFactor: 39 / 100,
                  heightFactor: 39 / 86,
                  child: Image.asset(
                    index == customPass ? R.assetsImagesLevelListMark : R.assetsImagesLevelListTick,
                    width: 39.w,
                    height: 39.w,
                  ),
                ),
              ),
            Align(
              alignment: Alignment(-0.12, 0.0),
              child: _LevelItemBg(
                index: index,
                customPass: customPass,
              ),
            ),
          ],
        ),
      ),
      selector: (_, model) => model.customPass,
    );
  }
}

class CurrentLevelItem extends StatelessWidget {
  final int index;

  const CurrentLevelItem(this.index);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => Provider.of<LevelListModel>(context, listen: false).logic.clickLevelItem(index),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Align(
            alignment: Alignment.topLeft,
            child: FractionallySizedBox(
                key: Provider.of<HomeModel>(context, listen: false).currentItemKey,
                widthFactor: 90 / 100,
                heightFactor: 82 / 86,
                child: Image.asset(
                  R.assetsImagesLevelListLock,
                  fit: BoxFit.contain,
                )),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: FractionallySizedBox(
              widthFactor: 39 / 100,
              heightFactor: 39 / 86,
              child: Image.asset(
                R.assetsImagesLevelListMark,
                width: 39.w,
                height: 39.w,
              ),
            ),
          ),
          Align(
            alignment: Alignment(-0.12, 0.0),
            child: _LevelItemBg(
              index: index,
              customPass: index,
            ),
          ),
        ],
      ),
    );
  }
}

class _LevelItemBg extends StatelessWidget {
  final int index;
  final int customPass;

  _LevelItemBg({this.index, this.customPass});

  @override
  Widget build(BuildContext context) {
    if (index <= customPass) {
      //表示已解锁
      return Text(
        "${(index + 1).toString().padLeft(2, '0')}",
        style: TextStyle(fontFamily: "baloob", fontSize: 32.sp, color: Colors.black),
      );
    } else {
      return Selector<LevelListModel, bool>(
        builder: (_, isSpecialLevel, child) => isSpecialLevel ? _SpecialLevelBg() : _UnlockBg(),
        selector: (_, model) => model.specialLevels != null && model.specialLevels.contains("${index + 1}"),
      );
    }
  }
}

class _SpecialLevelBg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
        widthFactor: 55 / 100,
        heightFactor: 50 / 86,
        child: Image.asset(
          R.assetsImagesLevelListReward,
        ));
  }
}

class _UnlockBg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
        widthFactor: 30 / 100,
        heightFactor: 36 / 86,
        child: Image.asset(
          R.assetsImagesLevelListBanBg,
        ));
  }
}
