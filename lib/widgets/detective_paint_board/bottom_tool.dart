import 'package:bestBrain/model/provider/color_paint_board.dart';
import 'package:bestBrain/model/provider/detective_paint_board_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class BottomTool extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 105,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          _Clear(),
          Selector<DetectivePaintBoardModel, Tuple2>(
            builder: (_, tuple2, child) => GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
              itemBuilder: (_, index) => _Item(tuple2.item1[index]),
              scrollDirection: Axis.horizontal,
              itemCount: tuple2.item2,
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(vertical: 7),
            ),
            selector: (_, model) => Tuple2(model.colorList, model.colorList.length),
          ),
          SizedBox(width: 15),
        ],
      ),
    );
  }
}

class _Clear extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<ColorPaintBoardModel>(context, listen: false).logic.clear(),
      child: Image.asset(
        R.assetsImagesIcClear,
        width: 96.5,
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
          selector: (_, model) => model.logic.color.value == color.value,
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
        margin: EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: color,
          border: Border.all(width: 2, color: Colors.white),
          borderRadius: BorderRadius.all(Radius.circular(40)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.16), blurRadius: 3, offset: Offset(0, 1.5)),
          ],
        ),
      ),
    );
  }
}
