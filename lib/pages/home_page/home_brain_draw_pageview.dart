import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/pages/home_page/home_level_list.dart';
import 'package:bestBrain/pages/home_page/home_story_list.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_top_bar.dart';

class HomeBrainDrawPageView extends StatefulWidget {
  @override
  _HomeBrainDrawPageViewState createState() => _HomeBrainDrawPageViewState();
}

class _HomeBrainDrawPageViewState extends State<HomeBrainDrawPageView> {
  PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _controller.animateToPage(Provider.of<HomeModel>(context, listen: false).initPage,
          duration: Duration(milliseconds: 10), curve: Curves.ease);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      HomeTopBar(),
      SizedBox(height: 76, child: HomeCenterBarView(controller: _controller)),
      Expanded(
          flex: 1,
          child: HomePageView(
            controller: _controller,
          ))
    ]);
  }
}

class HomePageView extends StatelessWidget {
  final PageController controller;

  HomePageView({this.controller});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
        controller: controller,
        itemCount: 2,
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) => Stack(
            alignment: Alignment.center,
            children: [
              index == 0 ? LevelListWidget() : HomeStoryList(),
            ]));
  }
}

class HomeCenterBarView extends StatelessWidget {
  final PageController controller;

  HomeCenterBarView({this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        _HomeTopBarWidget(S.of(context).level, controller, 0),
        SizedBox(width: 20),
        _HomeTopBarWidget(S.of(context).story, controller, 1),
      ],
    );
  }
}

class _HomeTopBarWidget extends StatefulWidget {
  final String text;

  final PageController controller;

  final int index;

  _HomeTopBarWidget(this.text, this.controller, this.index);

  @override
  __HomeTopBarWidgetState createState() => __HomeTopBarWidgetState();
}

class __HomeTopBarWidgetState extends State<_HomeTopBarWidget> {
  double _value;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() {
      var value = widget.controller.page - widget.index;
      setState(() {
        _value = (1 - (value.abs())).clamp(0, 1).toDouble();
      });
    });

    _value = widget.index == 0 ? 1.0 : 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        widget.controller.animateToPage(widget.index, duration: Duration(milliseconds: 250), curve: Curves.easeIn);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            alignment: Alignment.center,
            width: 80,
            child: Text(
              widget.text,
              maxLines: 1,
              overflow: TextOverflow.visible,
              style: TextStyle(
                  fontSize: 24,
                  color: Colors.black.withOpacity(_value < 0.4 ? 0.4 : _value),
                  fontWeight: FontWeight.w900),
            ),
          ),
          SizedBox(height: 3),
          widget.index == 0
              ? Transform(
                  transform: Matrix4.translationValues(100 - _value * 100, 1.0, 1.0),
                  alignment: Alignment.center,
                  child: Image.asset(R.assetsImagesHomeCenterTopBarPen, width: 52, height: 16))
              : Container(
                  width: 52,
                  height: 16,
                ),
//        Transform(
//            transform: Matrix4.diagonal3Values(_value , 1.0, 1.0),
//            alignment: widget.index == 0 ? Alignment.centerRight : Alignment.centerLeft,
//            child: Image.asset(R.assetsImagesHomeCenterTopBarPen, width: 52, height: 16)),
        ],
      ),
    );
  }
}
