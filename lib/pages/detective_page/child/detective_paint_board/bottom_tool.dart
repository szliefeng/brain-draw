import 'package:bestBrain/model/provider/color_paint_board.dart';
import 'package:bestBrain/model/provider/detective_paint_board_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/hex_color.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'tool_hide.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomTool extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 105.w,
      padding: EdgeInsets.symmetric(vertical: 5.w),
      child: ToolHide(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _Erase(),
            SizedBox(width: 15.w),
            Selector<DetectivePaintBoardModel, Tuple2>(
              builder: (_, tuple2, child) => GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
                itemBuilder: (_, index) => _Item(tuple2.item1[index]),
                scrollDirection: Axis.horizontal,
                itemCount: tuple2.item2,
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(vertical: 7.w),
              ),
              selector: (_, model) => Tuple2(model.colorList, model.colorList.length),
            ),
          ],
        ),
      ),
    );
  }
}

class _Erase extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<ColorPaintBoardModel>(context, listen: false).logic.erase(),
      child: Selector<ColorPaintBoardModel, bool>(
        builder: (_, erase, child) => Container(
          width: 66.5.w,
          height: 66.5.w,
          padding: EdgeInsets.only(left: 11.w, top: 8.5.w, right: 7.5.w, bottom: 9.5.w),
          decoration: BoxDecoration(
            color: erase ? HexColor('#9CD564') : Colors.white,
            border: Border.all(width: 2.w, color: Colors.white),
            borderRadius: BorderRadius.all(Radius.circular(15.w)),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10.w, offset: Offset(0, 1.5.w)),
            ],
          ),
          child: child,
        ),
        selector: (_, model) => model.erase,
        child: Image.asset(R.assetsImagesIcErase),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final Color color;

  _Item(this.color);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        _ColorButton(color),
        Selector<ColorPaintBoardModel, bool>(
          builder: (_, selected, child) => Visibility(
            visible: selected,
            child: _SelectedColorTip(),
          ),
          selector: (_, model) => !model.erase && model.logic.color.value == color.value,
        ),
      ],
    );
  }
}

class _SelectedColorTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Icon(Icons.done, color: Colors.white);
  }
}

class _ColorButton extends StatelessWidget {
  final Color color;

  _ColorButton(this.color);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<ColorPaintBoardModel>(context, listen: false).logic.setColor(color),
      child: Container(
        margin: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color: color,
          border: Border.all(width: 2.w, color: Colors.white),
          borderRadius: BorderRadius.all(Radius.circular(40.w)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.16), blurRadius: 3.w, offset: Offset(0, 1.5.w)),
          ],
        ),
      ),
    );
  }
}
