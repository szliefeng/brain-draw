import 'dart:math';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/home_ball_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/over_scroll_behavior.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BallGridView extends StatelessWidget {
  final int pageIndex;

  const BallGridView(this.pageIndex);

  @override
  Widget build(BuildContext context) {
    return OverScroll(
      child: GridView.builder(
        itemCount: min(gameBallList.length - pageIndex * 9, 9),
        physics: ClampingScrollPhysics(),
        padding: EdgeInsets.only(left: 18, top: 12, right: 18),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 12, mainAxisSpacing: 14, childAspectRatio: 1),
        itemBuilder: (_, index) => Selector<HomeBallModel, bool>(
          builder: (_, isOpen, child) => isOpen ? _UnlockItem(index + pageIndex * 9) : _LockItem(index + pageIndex * 9),
          selector: (_, model) => index + pageIndex * 9 <= model.level,
        ),
      ),
    );
  }
}

class _UnlockItem extends StatelessWidget {
  final int index;

  _UnlockItem(this.index);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => Provider.of<HomeBallModel>(context, listen: false).logic.onItem(index),
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesBallItemLockBg)),
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.center,
              child: Text(
                "${index + 1}",
                style: TextStyle(fontSize: 42, color: Colors.black, fontFamily: "baloob"),
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Transform.translate(
                offset: Offset(8.5, 8.5),
                child: Selector<HomeBallModel, int>(
                  builder: (_, level, child) => Image.asset(
                    index == level ? R.assetsImagesLevelListMark : R.assetsImagesLevelListTick,
                    width: 41,
                    height: 41,
                  ),
                  selector: (_, model) => model.level,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LockItem extends StatelessWidget {
  final int index;

  _LockItem(this.index);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesBallItemUnlockBg)),
      ),
      alignment: Alignment.center,
      child: Text(
        "${index + 1}",
        style: TextStyle(fontSize: 42, color: Colors.black, fontFamily: "baloob"),
      ),
    );
  }
}
