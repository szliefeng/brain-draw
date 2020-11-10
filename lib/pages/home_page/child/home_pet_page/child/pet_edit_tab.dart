import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_edit_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/size_extension.dart';

class PetEditTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58.5.w,
      child: Selector<PetModel, Tuple2>(
        builder: (_, tuple, child) {
          List<PetDecorationStyle> list = tuple.item1;

          int index = 0;

          return Row(
            children: list.map((style) => _Item(index: index++, length: list.length, petDecorationStyle: style)).toList(),
          );
        },
        selector: (_, model) => Tuple2(model.list ?? [], model.list?.length),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final int index;
  final int length;
  final PetDecorationStyle petDecorationStyle;

  _Item({this.index, this.length, this.petDecorationStyle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => Provider.of<PetEditModel>(context, listen: false).logic.onChangeTab(index),
      child: Selector<PetEditModel, bool>(
        builder: (_, isSelected, child) => _TabItemContainer(
          child: Image.asset(
            petDecorationStyle.icon,
            width: 44.w,
          ),
          index: index,
          length: length,
          isSelected: isSelected,
        ),
        selector: (_, model) => model.tabIndex == index,
      ),
    );
  }
}

class _TabItemContainer extends StatelessWidget {
  final Widget child;
  final int index;
  final int length;
  final bool isSelected;

  _TabItemContainer({@required this.child, this.index, this.length, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width / length;
    double border = 2.w;
    double offset = index == length - 1 ? 2 * border : border;

    return Container(
      width: width,
      child: OverflowBox(
        maxWidth: width + offset,
        alignment: Alignment.centerLeft,
        child: Transform.translate(
          offset: Offset(-border, 0),
          child: Stack(
            children: <Widget>[
              Container(
                alignment: Alignment(0, 0.2),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : HexColor('#E3E3E3'),
                  border: Border.all(width: 2.w),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16.5.w)),
                ),
                child: child,
              ),
              if (isSelected)
                Positioned(
                  bottom: 0,
                  left: 2.w,
                  right: 2.w,
                  child: Transform.translate(
                    offset: Offset(0, 2),
                    child: Container(height: 6.w, color: Colors.white),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
