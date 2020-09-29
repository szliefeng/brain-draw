import 'dart:math';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/ball_list_model.dart';
import 'package:bestBrain/pages/home_page/home_level_list.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/DotIndicator.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:bestBrain/widgets/over_scroll_behavior.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

import 'home_top_bar.dart';

const String _bgPath =
    "M41.4729,2.3687 L216.7379,2.3687 C241.8079,2.3687 280.7709,5.6127 310.5569,5.6127 C384.5559,5.6127 456.2999,2.3687 516.2869,2.3687 L601.5959,2.3687 C626.8669,-0.8533 637.3259,17.6177 637.3259,36.4277 C637.3259,36.4277 641.8729,93.5537 637.3259,134.6087 C631.7259,197.3467 639.5919,262.4087 637.3259,293.1237 C637.7579,352.2957 629.6259,490.7537 637.3259,555.6167 C637.2809,662.9417 637.3259,662.0977 637.3259,662.0977 C637.3259,680.9077 621.3259,696.1567 601.5959,696.1567 C601.5959,696.1567 501.6459,702.6667 385.2109,693.2657 C283.5789,687.1927 190.3239,692.7397 162.0849,696.1567 C101.8749,703.4407 41.4729,696.1567 41.4729,696.1567 C21.7399,696.1567 5.7429,680.9087 5.7429,662.0977 C5.7429,662.0977 -0.4801,651.9297 5.8209,538.8667 C13.4639,504.1497 6.6369,204.0277 5.7429,185.4787 C4.0429,150.2787 5.8209,122.1547 5.8209,95.8787 C5.8209,69.6027 5.7429,36.4277 5.7429,36.4277 C5.7429,17.6177 21.7399,2.3687 41.4729,2.3687";

class HomeBallPageView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        HomeTopBar(),
        Expanded(
          child: Container(
            alignment: Alignment.center,
            child: _BallView(),
          ),
        ),
        SizedBox(
          height: min(95, MediaQuery.of(context).size.height / 6),
        )
      ],
    );
  }
}

class _BallView extends StatefulWidget  {
  @override
  _BallViewState createState() => _BallViewState();
}

class _BallViewState extends State<_BallView>  with RouteAware, RouteObserverMixin, AutomaticKeepAliveClientMixin {

  @override
  void didPopNext() {
    Provider.of<BallListModel>(context, listen: false).initData();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BallListModel>(
      builder: (context,model,child) => Container(
        margin: EdgeInsets.only(left: 22, right: 16),
        constraints: BoxConstraints(maxWidth: 323 * 1.1, maxHeight: 448 * 1.1),
        alignment: Alignment.center,
        child: AspectRatio(
          aspectRatio: 323 / 448,
          child: Column(
            children: [
              Expanded(
                  child: Material(
                color: Colors.white,
                shape: ClipperShapeBorder(_bgPath, Size(645, 706), borderWidth: 4),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    Expanded(
                        child: PageView.builder(
                            physics: BouncingScrollPhysics(),
                            onPageChanged: (index) {
                              setState(() {});
                            },
                            controller: model.controller,
                            itemCount: (gameBallList.length / 9).ceil(),
                            itemBuilder: (context, index) => _BallGridList(index))),
                    Container(
                      height: 52,
                      alignment: Alignment(0.0, -0.4),
                      child: DotIndicator(
                        controller: model.controller,
                        itemCount: (gameBallList.length / 9).ceil(),
                      ),
                    ),
                  ],
                ),
              )),
              _GoPlayBall(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive =>true;
}

class _BallGridList extends StatelessWidget {
  final int page;

  const _BallGridList(this.page);

  @override
  Widget build(BuildContext context) {
    return OverScroll(
        child: GridView.builder(
      itemCount: min(gameBallList.length - page * 9, 9),
      physics: ClampingScrollPhysics(),
      padding: EdgeInsets.only(left: 18, top: 20, right: 12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, crossAxisSpacing: 7, mainAxisSpacing: 15, childAspectRatio: 90 / 87),
      itemBuilder: (context, index) => InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            Provider.of<BallListModel>(context,listen: false).clickBallsItem(index + page * 9);
          },
          child: _BallItem(index + page * 9)),
    ));
  }
}

class _BallItem extends StatelessWidget {
  final int index;

  const _BallItem(this.index);

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<BallListModel>(context, listen: false);

    return Stack(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.asset(
                index <= model.customPass ? R.assetsImagesBallItemLockBg : R.assetsImagesBallItemUnlockBg,
                width: 87,
                height: 87),
          ),
        ),
        Align(
          alignment: Alignment.center,
          child: Text(
            "${index + 1}",
            style: TextStyle(fontSize: 42, color: Colors.black, fontFamily: "baloob"),
          ),
        ),
        if (index <= model.customPass)
          Positioned(
            right: 0,
            bottom: 0,
            child: Transform.translate(
              offset: Offset(3, 2),
              child: index == model.customPass
                  ? LevelItemMark(
                      width: 41,
                    )
                  : Image.asset(
                      R.assetsImagesLevelListTick,
                      width: 41,
                      height: 41,
                    ),
            ),
          ),
      ],
    );
  }
}

class _GoPlayBall extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Provider.of<BallListModel>(context, listen: false).playBall();
      },
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        width: 220,
        height: 85,
        alignment: Alignment.center,
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesHomeBallListGoBg))),
        child: StrokeTextWidget(
          text: S.of(context).go,
          fontSize: 28,
          fontWeight: getFontWeight(context),
          fontFamily: getFamilyName(context),
        ),
      ),
    );
  }
}
