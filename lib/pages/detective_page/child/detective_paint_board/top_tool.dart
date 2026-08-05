import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/color_paint_board.dart';
import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/model/provider/detective_paint_board_model.dart';
import 'package:bestBrain/pages/detective_page/child/detective_paint_board/tool_hide.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/hex_color.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopTool extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned(
          left: 8.5.w,
          top: 10.w,
          child: ToolHide(
            duration: Duration.zero,
            child: Selector<DetectivePaintBoardModel, bool>(
              builder: (_, isPainted, child) => isPainted ? _Undo() : SizedBox.shrink(),
              selector: (_, model) => !model.isShowClear,
            ),
          ),
        ),
        Positioned(
          left: 13.w,
          top: 13.w,
          child: ToolHide(
            duration: Duration.zero,
            child: Selector<DetectivePaintBoardModel, bool>(
              builder: (_, isPainted, child) => isPainted ? _Clear() : SizedBox.shrink(),
              selector: (_, model) => model.isShowClear,
            ),
          ),
        ),
        Positioned(
          right: 15.w,
          top: 15.w,
          child: ToolHide(
            child: _Progress(),
          ),
        ),
        Positioned(
          right: 3.w,
          top: 43.w,
          child: ToolHide(
            child: Selector<DetectivePaintBoardModel, bool>(
              builder: (_, isPainted, child) => isPainted ? _NextButton() : SizedBox.shrink(),
              selector: (_, model) => model.isPainted,
            ),
          ),
        ),
      ],
    );
  }
}

class _Undo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        FeedbackUtil.click();
        Provider.of<ColorPaintBoardModel>(context, listen: false).logic.undo();
      },
      child: Padding(
        padding: EdgeInsets.all(5.w),
        child: Selector<ColorPaintBoardModel, bool>(
          builder: (_, undo, child) => Container(
            width: 33.w,
            height: 33.w,
            decoration: BoxDecoration(
              color: undo ? HexColor('#F7CC4D') : HexColor('#D6D6D6'),
              border: Border.all(color: Colors.white, width: 2.w),
              borderRadius: BorderRadius.circular(30.w),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.16), blurRadius: 3.w, offset: Offset(0, 1.5.w)),
              ],
            ),
            child: Icon(Icons.refresh, size: 25.w),
          ),
          selector: (_, model) => model.previousPicture != null,
        ),
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<DetectiveModel, Tuple2>(
      builder: (_, tuple2, child) => tuple2.item2 == null
          ? SizedBox.shrink()
          : Container(
              width: 69.w,
              height: 30.w,
              decoration: BoxDecoration(
                color: HexColor('#D6D6D6'),
                borderRadius: BorderRadius.all(Radius.circular(45.w)),
              ),
              alignment: Alignment.center,
              child: Text(
                '${tuple2.item1}/${tuple2.item2}',
                style: TextStyle(fontSize: 20.sp, fontFamily: 'baloob'),
              ),
            ),
      selector: (_, model) => Tuple2(model.index + 1, model.gameDetectiveBean?.descList?.length),
    );
  }
}

class _NextButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector2<DetectiveModel, DetectivePaintBoardModel, Tuple3>(
      builder: (_, tuple3, child) {
        if (tuple3.item2 == 0 || !tuple3.item3) {
          return SizedBox.shrink();
        } else {
          var text;
          var onTap;
          if (tuple3.item1 >= tuple3.item2 - 1) {
            text = S.of(context).done;
            onTap = () => Provider.of<DetectivePaintBoardModel>(context, listen: false).logic.onDone();
          } else {
            text = S.of(context).next_2;
            onTap = () => Provider.of<DetectivePaintBoardModel>(context, listen: false).logic.onNext();
          }

          return InkWell(
            onTap: onTap,
            child: Container(
              constraints: BoxConstraints(minWidth: 73.w, minHeight: 34.w),
              margin: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: HexColor('#8AD850'),
                borderRadius: BorderRadius.all(Radius.circular(45.w)),
                border: Border.all(width: 2.w),
              ),
              alignment: Alignment.center,
              child: StrokeTextWidget(
                text: text,
                fontSize: 18.sp,
              ),
            ),
          );
        }
      },
      selector: (_, model, detectivePaintBoardModel) => Tuple3(model.index, model.gameDetectiveBean?.descList?.length ?? 0, detectivePaintBoardModel.isPainted),
    );
  }
}

class _Clear extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<DetectivePaintBoardModel>(context, listen: false).logic.onClear(),
      child: Container(
        constraints: BoxConstraints(minWidth: 73.w, minHeight: 34.w),
        decoration: BoxDecoration(
          color: HexColor('#FFCB20'),
          borderRadius: BorderRadius.all(Radius.circular(45.w)),
          border: Border.all(width: 2.w),
        ),
        alignment: Alignment.center,
        child: StrokeTextWidget(
          text: S.of(context).clear,
          fontSize: 20.sp,
        ),
      ),
    );
  }
}
