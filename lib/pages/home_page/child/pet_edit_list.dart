import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_edit_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class PetEditList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      child: Selector<PetEditModel, PetDecorationStyle>(
        builder: (_, petDecorationStyle, child) => ListView.builder(
          key: ObjectKey(petDecorationStyle),
          physics: BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          itemBuilder: (_, index) => _Item(petDecorationStyle.id, petDecorationStyle.decorationList[index]),
          itemCount: petDecorationStyle.decorationList.length,
          padding: EdgeInsets.symmetric(horizontal: 8),
          scrollDirection: Axis.horizontal,
          itemExtent: 102.5,
        ),
        selector: (_, model) => model.petDecorationStyle,
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final String styleId;
  final PetDecoration petDecoration;

  _Item(this.styleId, this.petDecoration);

  Function onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => onTap?.call(),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14),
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
                    onTap = () => Provider.of<PetModel>(context, listen: false).logic.onUse(styleId, petDecoration);
                    return Container();
                  } else if (petDecoration.type == PetDecorationType.COIN) {
                    //未解锁 金币类型
                    onTap = () => Provider.of<PetModel>(context, listen: false).logic.onBuy(styleId, petDecoration);
                    return _CoinContainer(petDecoration.coin);
                  } else {
                    //无效
                    return Container();
                  }
                },
                selector: (_, model) => Tuple3(model.selectIdMap[styleId], model.unlockIdMap[styleId], model.unlockIdMap[styleId]?.length),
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
    return Container(
      width: 90,
      height: 82,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcPetDecorationItemBg)),
      ),
      alignment: Alignment.center,
      child: Image.asset(icon, width: 58),
    );
  }
}

class _CoinContainer extends StatelessWidget {
  final int coin;

  _CoinContainer(this.coin);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 74,
      height: 27,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(width: 2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: <Widget>[
          SizedBox(width: 4.5),
          Image.asset(R.assetsImagesIcCoin, width: 17),
          Expanded(
            child: Text(
              '$coin',
              style: TextStyle(fontSize: 16, fontFamily: 'baloob'),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(width: 8),
        ],
      ),
    );
  }
}

class _Selected extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(R.assetsImagesIcSelected, width: 29);
  }
}
