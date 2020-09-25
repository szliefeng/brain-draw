import 'dart:math';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/brush_bean.dart';
import 'package:bestBrain/model/provider/brush_list_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/common_top_bar.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BrushListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        resizeToAvoidBottomPadding: false,
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                R.assetsImagesSignInBg,
                fit: BoxFit.cover,
              ),
              Align(
                alignment: Alignment.topCenter,
                child: CommonTopBar(
                  onBack: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
              Positioned(
                top: 140,
                bottom: 225,
                left: 0,
                right: 0,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Container(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.width * 0.8,
                            child: _BrushPageView()),
                      ),
                      Container(
                        width: 80,
                        height: 80,
                        alignment: Alignment.center,
                        child: _PageViewBottomWidget(),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 65,
                child: _BrushBottom(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

///笔刷的PageView
class _BrushPageView extends StatefulWidget {
  @override
  __BrushPageViewState createState() => __BrushPageViewState();
}

class __BrushPageViewState extends State<_BrushPageView> {
  final List<Widget> imageSliders = brushList.map((item) => _BrushItem(item)).toList();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<BrushListModel>(context, listen: false).regenerateBrushList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      carouselController: Provider.of<BrushListModel>(context, listen: false).controller,
      options: CarouselOptions(
          height: MediaQuery.of(context).size.width * 0.8,
          viewportFraction: 0.52,
          enlargeCenterPage: true,
          enableInfiniteScroll: false,
          scrollPhysics: BouncingScrollPhysics(),
          onPageChanged: (index, reason) {
            Provider.of<BrushListModel>(context, listen: false).changePageIndex(index);
          }),
      items: imageSliders,
    );
  }
}

///笔刷的Item
class _BrushItem extends StatelessWidget {
  final BrushBean item;

  const _BrushItem(this.item);

  @override
  Widget build(BuildContext context) {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()..rotateZ(2 / pi),
      child: Image.asset(item.brushPic),
    );
  }
}

class _PageViewBottomWidget extends StatelessWidget {
  Widget _getWidget(BrushStatus brushStatus) {
    switch (brushStatus) {
      case BrushStatus.unLock:
        return SizedBox.shrink();
      case BrushStatus.equipment:
        return Image.asset(
          R.assetsImagesBrushEquipmentPic,
          width: 61,
          height: 46,
        );
      case BrushStatus.lock:
        return Image.asset(
          R.assetsImagesBrushUnlockPic,
          width: 49,
          height: 56,
        );
      default:
        return SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BrushListModel>(
      builder: (context, model, child) => FutureBuilder(
        future: model.getBrushStatus(),
        initialData: null,
        builder: (context, data) => Visibility(
          visible: data.data != null,
          child: _getWidget(data.data),
        ),
      ),
    );
  }
}

class _BrushBottom extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        Provider.of<BrushListModel>(context, listen: false).clickItem(context);
      },
      child: Container(
        width: 220,
        height: 105,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: _BottomBg(),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: _BottomVideo(),
            )
          ],
        ),
      ),
    );
  }
}

class _BottomVideo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<BrushListModel, int>(
      selector: (context, model) => model.getCurrentVideoCount(),
      builder: (context, count, child) => Visibility(
        visible: count != 0,
        child: Container(
          width: 89,
          height: 43,
          alignment: Alignment.center,
          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesBrushVideoBg))),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                R.assetsImagesBrushVideoPic,
                width: 32,
                height: 31,
              ),
              SizedBox(width: 5),
              Text(
                "x$count",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomBg extends StatelessWidget {
  String _getImage(BrushStatus status) {
    switch (status) {
      case BrushStatus.unLock:
        return R.assetsImagesBrushHasEquipmentBg;
      case BrushStatus.equipment:
        return R.assetsImagesBrushEquipmentBg;
      case BrushStatus.lock:
        return R.assetsImagesBrushUnlockBg;
      default:
        return R.assetsImagesBrushUnlockBg;
    }
  }

  String _getText(BuildContext context, BrushStatus status) {
    switch (status) {
      case BrushStatus.unLock:
        return S.of(context).equipment;
      case BrushStatus.equipment:
        return S.of(context).equipped;
      case BrushStatus.lock:
        return S.of(context).unlock;
      default:
        return S.of(context).unlock;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BrushListModel>(
      builder: (context, model, child) => FutureBuilder<BrushStatus>(
        future: model.getBrushStatus(),
        initialData: null,
        builder: (context, data) => Visibility(
          visible: data.data != null,
          child: Container(
            width: 220,
            height: 85,
            decoration: BoxDecoration(
                image: DecorationImage(
              image: AssetImage(_getImage(data.data)),
            )),
            alignment: Alignment(0.0, 0.1),
            child: StrokeTextWidget(
              text: _getText(context, data.data),
              fontSize: 24,
              strokeWidth: 4,
              fontFamily: getFamilyName(context),
              fontWeight: getFontWeight(context),
            ),
          ),
        ),
      ),
    );
  }
}
