import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/home_main_line_list_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/story_list_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/child/game_story_progress.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/mark_tag.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/story_helper.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:bestBrain/widgets/over_scroll_behavior.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:tuple/tuple.dart';

class HomeStoryList extends StatefulWidget {
  @override
  _HomeStoryListState createState() => _HomeStoryListState();
}

class _HomeStoryListState extends State<HomeStoryList>
    with RouteAware, RouteObserverMixin, AutomaticKeepAliveClientMixin {
  ScrollController _controller;
  StoryListModel _model;

  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_home_story_list");

    _controller = ScrollController();
    _model = Provider.of<StoryListModel>(context, listen: false)..setScrollController(_controller);
    _model.initData();
  }

  @override
  void dispose() {
    _controller?.dispose();
    _model.setScrollController(null);
    super.dispose();
  }

  @override
  void didPopNext() {
    Provider.of<StoryListModel>(context, listen: false).initData();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StoryListModel>(
        builder: (context, model, child) => Container(
              width: 360.tws_1_5,
              child: NotificationListener<ScrollNotification>(
                onNotification: (scrollNotification) {
                  if (scrollNotification.runtimeType == ScrollUpdateNotification) {
                    var delta = (scrollNotification as ScrollUpdateNotification).scrollDelta;
                    if (delta < 0 && delta.abs() > 1) {
                      Provider.of<HomeMainLineListModel>(context, listen: false).logic.setShrinkageTopBar(false);
                    } else if (delta > 0 && delta.abs() > 1) {
                      Provider.of<HomeMainLineListModel>(context, listen: false).logic.setShrinkageTopBar(true);
                    }
                  } else if (scrollNotification.runtimeType == OverscrollNotification) {
                    var overscroll = (scrollNotification as OverscrollNotification).overscroll;
                    if (overscroll < 0 && overscroll.abs() > 1) {
                      Provider.of<HomeMainLineListModel>(context, listen: false).logic.setShrinkageTopBar(false);
                    }
                  }
                  return true;
                },
                child: OverScroll(
                  child: ListView.builder(
                    itemCount: gameStoryList.length,
                    physics: ClampingScrollPhysics(),
                    controller: _controller,
                    padding: EdgeInsets.only(left: 29.w, right: 29.w, bottom: 30.w),
                    itemBuilder: (context, index) => InkWell(
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () {
                          Provider.of<StoryListModel>(context, listen: false).clickStoryItem(index);
                        },
                        child: index == 0
                            ? StoryItem(index, key: Provider.of<HomeModel>(context, listen: false).currentStoryKey)
                            : StoryItem(index)),
                  ),
                ),
              ),
            ));
  }

  @override
  bool get wantKeepAlive => true;
}

const String _storyPath =
    "M255.8499,402.3399 C222.2699,402.3399 172.1599,401.3399 114.7699,399.4199 C76.7099,398.1699 26.4899,396.1699 -0.0001,394.6599 C3.5599,367.7799 6.4699,339.9499 8.6299,311.9599 C11.5599,274.0799 13.0499,236.7799 13.0499,201.0999 C13.0499,165.6899 11.5899,128.6799 8.6999,91.0999 C6.5599,63.1699 3.6799,35.4599 0.1399,8.6199 C19.4099,7.4099 63.5499,5.2299 114.9399,3.3199 C155.6999,1.8099 213.2299,-0.0001 255.8499,-0.0001 C298.4709,-0.0001 356.0999,1.8099 396.8499,3.3199 C448.3399,5.2399 492.5299,7.4099 511.8499,8.6299 C508.3199,35.4499 505.4399,63.1999 503.2899,91.0899 C500.3999,128.6799 498.9399,165.6899 498.9399,201.0899 C498.9399,236.7699 500.4309,274.0899 503.3599,311.9499 C505.5199,339.9499 508.4309,367.7599 511.9899,394.6509 C492.9199,395.7699 449.9899,397.6509 397.0699,399.4099 C339.5899,401.2999 289.4899,402.3399 255.8499,402.3399 Z";

class StoryItem extends StatelessWidget {
  final int index;

  const StoryItem(this.index, {Key key}) : super(key: key);

  Future<Tuple2<bool, bool>>_getStoryConfig(int index) async {
    var storyBean = gameStoryList[index];

    var isAll = await StoryHelper.isFinishAllStory(storyBean.title);
    var isUpdate = await StoryHelper.isUpdateSequel(storyBean.levelVersionCode, storyBean.title);
    return Tuple2(isAll, isUpdate);
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<StoryListModel>(context, listen: false);
    final lockModel = Provider.of<LockModeModel>(context, listen: false);

    if (gameStoryList[index].title == christmasName) return SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.only(top: 25.tws_1_5, bottom: 25.tws_1_5),
      child: AspectRatio(
        aspectRatio: 297 / 280,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            Container(
              alignment: Alignment.center,
              child: FractionallySizedBox(
                widthFactor: 257 / 297,
                heightFactor: 203 / 280,
                child: Material(
                  color: Color(0xffefefef),
                  clipBehavior: Clip.antiAlias,
                  shape: ClipperShapeBorder(_storyPath, Size(512, 403), borderWidth: 4.tws_1_5),
                  child: _StoryItemStatus(
                    lockKey: gameStoryList[index].title,
                    model: model,
                    index: index,
                  ),
                ),
              ),
            ),
            Positioned.fill(child: Image.asset(R.assetsImagesStoryItemLockBg)),
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                height: 42.tws_1_5,
                alignment: Alignment.center,
                child: FutureBuilder(
                  future: TranslationHelper.translationTitle(context, gameStoryList[index].title),
                  initialData: "",
                  builder: (context, builder) => StrokeTextWidget(
                      text: builder.hasData ? builder.data : "",
                      fontSize: 18.sp_1_5,
                      secondColor: Color(0xffFFCB20),
                      strokeWidth: 3.tws_1_5),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: FutureBuilder<Tuple2<bool, bool>>(
                future: _getStoryConfig(index),
                initialData: null,
                builder: (_, snap) {
                  final data = snap.data;

                  if (data == null || !lockModel.lockModeMap[gameStoryList[index].title].status) {
                    return SizedBox.shrink();
                  }
                  if (data.item1) {
                    return _AllPassed();
                  }

                  return _BottomProgress(
                    schedule: model.getSchedule(index),
                    gameStoryBean: gameStoryList[index],
                    isUpdate: data.item2,
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _StoryItemStatus extends StatelessWidget {
  final String lockKey;

  final StoryListModel model;

  final int index;

  _StoryItemStatus({@required this.lockKey, this.model, this.index});

  @override
  Widget build(BuildContext context) {
    return Selector<LockModeModel, bool>(
      selector: (_, model) => model.lockModeMap[lockKey].status,
      builder: (_, status, child) => Stack(
        children: [
          ColorFiltered(
              colorFilter: ColorFilter.mode(Colors.grey, status ? BlendMode.dst : BlendMode.saturation),
              child: MaterialView(model.getScheduleAnimation(index), false)),
          Visibility(
            visible: !status,
            child: Align(
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Image.asset(
                    R.assetsImagesStoryListLock,
                    width: 65.tws_1_5,
                    height: 78.tws_1_5,
                  ),
                  SizedBox(height: 10.w),
                  StrokeTextWidget(
                    text: S.of(context).levelUnlocked(Provider.of<LockModeModel>(context, listen: false).lockModeMap[lockKey].level),
                    fontSize: 18.sp_1_5,
                    fontWeight: FontWeight.w900,
                    fontFamily: "",
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomProgress extends StatefulWidget {
  const _BottomProgress({this.schedule, this.gameStoryBean, this.isUpdate = false});

  final int schedule;

  final GameStoryBean gameStoryBean;

  final bool isUpdate;

  @override
  __BottomProgressState createState() => __BottomProgressState();
}

class __BottomProgressState extends State<_BottomProgress> {
  double _width = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0.0, 6.w),
      child: Container(
        height: 66.w,
        margin: EdgeInsets.symmetric(horizontal: 60.w),
        child: Stack(
          children: [
            GameStoryProgress(
                schedule: widget.schedule,
                gameStoryBean: widget.gameStoryBean,
                isAnimation: false,
                onSchedule: (width) {
                  _width = width;
                }),
            Visibility(
              visible: widget.isUpdate,
              child: Positioned(
                top: 0,
                left: _width + 24.w,
                child: Transform.translate(
                  offset: Offset(0.0, -12.w),
                  child: MarkTag(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AllPassed extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 176.w,
      height: 84.w,
      margin: EdgeInsets.only(bottom: 18.w),
      alignment: Alignment(0.0, 0.44),
      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesStoryAllPast))),
      child: Text(
        S.of(context).passAll,
        style: TextStyle(
          fontSize: 16.sp,
          color: Colors.black,
          fontWeight: FontWeight.bold
        ),
      ),
    );
  }
}

