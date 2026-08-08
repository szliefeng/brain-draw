import 'package:flutter/material.dart';

class DotIndicator extends StatefulWidget {
  DotIndicator({
    this.controller,
    this.itemCount = 0,
  }) : assert(controller != null);

  /// PageView的控制器
  final PageController? controller;

  /// 指示器的个数
  final int itemCount;

  @override
  _DotIndicatorState createState() => _DotIndicatorState();
}

class _DotIndicatorState extends State<DotIndicator> {
  @override
  void initState() {
    super.initState();

    widget.controller!.addListener(() {
      if (mounted) setState(() {});
    });
  }

  /// 普通的颜色
  final Color normalColor = Color(0xffD6D6D6);

  /// 选中的颜色
  final Color selectedColor = Color(0xffFFCB20);

  /// 点的大小
  final double size = 14.0;

  /// 点的间距
  final double spacing = 4.0;

  /// 点的Widget
  Widget _buildIndicator(int index, int pageCount, double dotSize, double spacing) {
    // 是否是当前页面被选中
    bool isCurrentPageSelected = index == (widget.controller!.page != null ? widget.controller!.page!.round() % pageCount : 0);

    return new Container(
      height: size,
      width: size + (2 * spacing),
      child: new Center(
        child: new Material(
          color: isCurrentPageSelected ? selectedColor : normalColor,
          type: MaterialType.circle,
          child: new Container(
            width: dotSize,
            height: dotSize,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xff262626), width: 2),
              borderRadius: BorderRadius.circular(99),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return new Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: new List<Widget>.generate(widget.itemCount, (int index) {
        return _buildIndicator(index, widget.itemCount, size, spacing);
      }),
    );
  }
}
