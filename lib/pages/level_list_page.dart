import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/level_list_model.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/common_top_bar.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:simple_animations/simple_animations.dart';

class LevelListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        backgroundColor: Color(0xffffffff),
        body: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              Image.asset(R.assetsImagesSignInBg, fit: BoxFit.cover),
              Align(
                  alignment: Alignment.topCenter,
                  child: CommonTopBar(
                    onBack: () {
                      MusicPlayUtil.playButtonMusic(context);
                      Navigator.of(context).pop();
                    },
                  )),
              Align(
                alignment: Alignment.topCenter,
                child: _LevelListWidget(),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelListWidget extends StatefulWidget {
  @override
  __LevelListWidgetState createState() => __LevelListWidgetState();
}

class __LevelListWidgetState extends State<_LevelListWidget> with  RouteAware, RouteObserverMixin {

  bool _isShowTopMask = false;

  @override
  void didPopNext() {
      Provider.of<LevelListModel>(context,listen: false).initData();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LevelListModel>(
      builder: (context, model, child) => Container(
        margin: EdgeInsets.only( top: 64.0 + 24),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    padding: EdgeInsets.only(left: 29,right: 23),
                    constraints: BoxConstraints(maxWidth: 308 * 1.2),
                    child: NotificationListener<ScrollNotification>(
                      onNotification: (scrollNotification){
                        var pixels = scrollNotification.metrics.pixels;
                        if(pixels > 0){
                          setState(() {
                            _isShowTopMask = true;
                          });
                        }else{
                          setState(() {
                            _isShowTopMask = false;
                          });
                        }
                        return true;
                      },
                      child: GridView.builder(
                        shrinkWrap: true,
                        itemCount: gameProfileList.length,
                        physics: BouncingScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, crossAxisSpacing: 6, mainAxisSpacing: 18, childAspectRatio: 151 / 148),
                        itemBuilder: (context, index) => InkWell(
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () {
                              if (index <= model.customPass) {
                                MusicPlayUtil.playButtonMusic(context);
                                PageConfig.instance.startGamePage(context, selectLevel: index);
                              }
                            },
                            child: LevelItem(index)),
                      ),
                    ),
                  ),
                  if(_isShowTopMask)
                    Align(
                      alignment: Alignment.topCenter,
                      child: _TopWhiteMask(),
                    ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: _BottomWhiteMask(),
                  )
                ],
              ),
            ),
            TmpAdMobBanner(),
          ],
        ),
      ),
    );
  }
}

class _TopWhiteMask extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xffffffff), Color(0xB3ffffff),Color(0x00ffffff)])),
    );
  }
}

class _BottomWhiteMask extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x00ffffff),Color(0xB3ffffff), Color(0xffffffff)])),
    );
  }
}

class LevelItem extends StatefulWidget {
  final int index;

  LevelItem(this.index);

  @override
  _LevelItemState createState() => _LevelItemState();
}

class _LevelItemState extends State<LevelItem> {

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<LevelListModel>(context, listen: false);
    return Stack(
      children: <Widget>[
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          right: 6,
          child: Image.asset(model.getLevelItemBg(widget.index), width: 145, height: 148),
        ),
        if (widget.index <= model.customPass)
          Positioned(
            left: 20,
            top: 21,
            right: 25,
            bottom: 6,
            child: MaterialView(GameHelper.getGameProfileBean(gameProfileList[widget.index]), widget.index < model.customPass ? true : false),
          ),
        if (widget.index <= model.customPass)
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            right: 6,
            child: Image.asset(
                widget.index == model.customPass ? R.assetsImagesLevelListStayTopBg : R.assetsImagesLevelListLockTopBg,
                width: 145, height: 148
            ),
          ),
        if (widget.index <= model.customPass)
          Positioned(
            right: 0,
            bottom: 2,
            child: widget.index == model.customPass
                ? _LevelItemMark()
                : Image.asset(
              R.assetsImagesLevelListTick,
              width: 64,
              height: 64,
            ),
          ),
        Align(
          alignment: Alignment.topCenter,
          child: Text(
            "${(widget.index + 1).toString().padLeft(2, '0')}",
            style: TextStyle(fontFamily: "baloob", fontSize: 21, color: Color(0xff2b2b2b)),
          ),
        ),
      ],
    );
  }
}

enum MarkTween { angle }

class _LevelItemMark extends StatefulWidget {
  @override
  __LevelItemMarkState createState() => __LevelItemMarkState();
}

class __LevelItemMarkState extends State<_LevelItemMark> {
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
            child: Image.asset(R.assetsImagesLevelListMark, width: 64, height: 64)));
  }
}
