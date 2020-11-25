import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_main_line_list_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_level_list.dart';
import 'home_story_list.dart';
import 'package:flutter_screenutil/size_extension.dart';

class HomeBrainDrawPageView extends StatefulWidget {
  @override
  _HomeBrainDrawPageViewState createState() => _HomeBrainDrawPageViewState();
}

class _HomeBrainDrawPageViewState extends State<HomeBrainDrawPageView> {
  PageController _controller;
  HomeMainLineListModel _model;

  @override
  void initState() {
    super.initState();

    _controller = PageController();

    _model = Provider.of<HomeMainLineListModel>(context, listen: false);

    _model.setPageController(_controller);
  }

  @override
  void dispose() {
    _model.setPageController(null);
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 60.w, child: HomeCenterBarView(controller: _controller)),
        Expanded(
          child: HomePageView(
            controller: _controller,
          ),
        ),
      ],
    );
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
        ],
      ),
    );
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
        SizedBox(width: 20.w),
        _HomeTopBarWidget(S.of(context).story, controller, 1, key: Provider.of<HomeModel>(context,listen: false).storyTabKey,),
      ],
    );
  }
}

class _HomeTopBarWidget extends StatefulWidget {
  final String text;

  final PageController controller;

  final int index;

  _HomeTopBarWidget(this.text, this.controller, this.index, {Key key}) : super(key: key);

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

    _value = (1 - ((widget.controller.initialPage - widget.index).abs())).clamp(0, 1).toDouble();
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
            width: 80.w,
            child: Text(
              widget.text,
              maxLines: 1,
              overflow: TextOverflow.visible,
              style: TextStyle(fontSize: 24.sp, color: Colors.black.withOpacity(_value < 0.4 ? 0.4 : _value), fontWeight: FontWeight.w900),
            ),
          ),
          SizedBox(height: 3.w),
          widget.index == 0
              ? Transform(
                  transform: Matrix4.translationValues(100.w - _value * 100.w, 1.0, 1.0),
                  alignment: Alignment.center,
                  child: Image.asset(
                    R.assetsImagesHomeCenterTopBarPen,
                    width: 52.w,
                    height: 16.w,
                  ),
                )
              : Container(
                  width: 52.w,
                  height: 16.w,
                ),
        ],
      ),
    );
  }
}
