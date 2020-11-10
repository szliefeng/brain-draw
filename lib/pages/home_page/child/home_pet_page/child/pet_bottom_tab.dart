import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_edit_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/size_extension.dart';

class PetBottomTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            height: 63.w,
            margin: EdgeInsets.only(bottom: 24.w),
            child: Selector<PetModel, Tuple2>(
              builder: (_, tuple, child) {
                List<PetDecorationStyle> list = tuple.item1;

                int index = 0;
                return Row(
                  children: list.map((style) => _Item(index: index++, image: style.image)).toList(),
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
  final int index;
  final String image;

  _Item({this.index, this.image});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () => Provider.of<PetEditModel>(context, listen: false).logic.onTab(index),
      child: Image.asset(
        image,
        width: 63.w,
      ),
    );
  }
}
