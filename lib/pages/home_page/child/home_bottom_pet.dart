import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class HomeBottomPet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            height: 63,
            margin: EdgeInsets.only(bottom: 24),
            child: Selector<PetModel, Tuple2>(
              builder: (_, tuple, child) {
                List<PetDecorationStyle> list = tuple.item1;

                return Row(
                  children: list.map((style) => _Item(id: style.id, image: style.image)).toList(),
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                );
              },
              selector: (_, model) => Tuple2(model.list ?? [], model.list?.length),
            ),
          ),
          TmpAdMobBanner(),
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final String id;
  final String image;

  _Item({this.id, this.image});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () {},
      child: Image.asset(
        image,
        width: 63,
      ),
    );
  }
}
