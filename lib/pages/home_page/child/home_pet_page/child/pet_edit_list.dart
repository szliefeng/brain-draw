import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_edit_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/size_extension.dart';

class PetEditList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120.w,
      child: Selector<PetEditModel, PetDecorationStyle>(
        builder: (_, petDecorationStyle, child) => ListView.builder(
          key: ObjectKey(petDecorationStyle),
          physics: BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          itemBuilder: (_, index) => _Item(petDecorationStyle, petDecorationStyle.decorationList[index]),
          itemCount: petDecorationStyle.decorationList.length,
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          scrollDirection: Axis.horizontal,
          itemExtent: 102.5.w,
        ),
        selector: (_, model) => model.petDecorationStyle,
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final PetDecorationStyle style;
  final PetDecoration petDecoration;

  _Item(this.style, this.petDecoration);

  Function onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => onTap?.call(),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.w),
        child: Stack(
          children: <Widget>[
            Align(
              alignment: Alignment.topCenter,
              child: _ImageContainer(petDecoration.icon),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Selector<PetModel, Tuple3>(
                builder: (_, tuple, child) {
                  int selectedId = tuple.item1;
                  List<int> unlockIdList = tuple.item2;

                  onTap = null;

                  if (selectedId == null || unlockIdList == null) return Container();

                  if (selectedId == petDecoration.id || (selectedId == -1 && petDecoration.type == PetDecorationType.DEFAULT)) {
                    //当前选中
                    return _Selected();
                  } else if (unlockIdList.contains(petDecoration.id) || petDecoration.type == PetDecorationType.DEFAULT) {
                    //已解锁 或 默认
                    onTap = () => Provider.of<PetModel>(context, listen: false).logic.onUse(style, petDecoration);
                    return Container();
                  } else if (petDecoration.type == PetDecorationType.COIN) {
                    //未解锁 金币类型
                    onTap = () => Provider.of<PetModel>(context, listen: false).logic.onBuy(style, petDecoration);
                    return _CoinContainer(petDecoration.coin);
                  } else {
                    //无效
                    return Container();
                  }
                },
                selector: (_, model) => Tuple3(model.selectDecorationMap[style.id]?.id, model.unlockIdMap[style.id], model.unlockIdMap[style.id]?.length),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImageContainer extends StatelessWidget {
  final String icon;

  _ImageContainer(this.icon);

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      icon,
      width: 90.w,
      height: 82.w,
    );
  }
}

class _CoinContainer extends StatelessWidget {
  final int coin;

  _CoinContainer(this.coin);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 74.w,
      height: 27.w,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(width: 2.w),
        borderRadius: BorderRadius.circular(20.w),
      ),
      child: Row(
        children: <Widget>[
          SizedBox(width: 4.5.w),
          Image.asset(R.assetsImagesIcCoin, width: 17.w),
          Expanded(
            child: Selector<PlayerModel, bool>(
              builder: (_, available, child) => Text(
                '$coin',
                style: TextStyle(fontSize: 16.sp, color: available ? Colors.black : Colors.red,fontFamily: 'baloob'),
                textAlign: TextAlign.center,
              ),
              selector: (_, model) => model.coin >= coin,
            ),
          ),
          SizedBox(width: 8.w),
        ],
      ),
    );
  }
}

class _Selected extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(R.assetsImagesIcSelected, width: 29.w);
  }
}
