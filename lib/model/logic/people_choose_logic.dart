import 'dart:async';
import 'dart:ui';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';

class PeopleChooseLogic {
  PeopleChooseModel _model;

  Timer _scrollerTimer;

  PeopleChooseLogic(this._model);

  void init(List<String> clueList) async {
    await _getPeopleList();
    _model.refresh();
  }

  Future _getPeopleList() async {
    //模拟 根据线索 提供候选人列表
    await Future.delayed(const Duration(milliseconds: 50));

    _model.peopleList = [
      R.assetsImagesTestPeople1,
      R.assetsImagesTestPeople2,
      R.assetsImagesTestPeople3,
      R.assetsImagesTestPeople1,
      R.assetsImagesTestPeople2,
      R.assetsImagesTestPeople3,
      R.assetsImagesTestPeople1,
      R.assetsImagesTestPeople2,
      R.assetsImagesTestPeople3,
      R.assetsImagesTestPeople1,
      R.assetsImagesTestPeople2,
      R.assetsImagesTestPeople3,
    ];

    _model.answerIndex = 3;
  }

  void initScrollList() {
    _model.scrollController.addListener(() {
      if (_model.isScrolled) _cancelChoose();
    });
  }

  void choosePeople(GlobalKey key, int index, AnimationController controller) {
    if (!_model.isScrolled) return;

    _model.isScrolled = false;
    _model.refresh();

    _scrollCurrentItem(key, index, () => _choosePeople(index, controller));
  }

  void arrest() {
    if (_model.chooseIndex == null) return;
    if (_scrollerTimer?.isActive ?? false) return;

    var status = _model.chooseIndex == _model.answerIndex;

    _model.showArrest = false;
    _model.isScrolled = false;
    _model.refresh();

    _model.detectiveModel.logic.onComplete(status);

    //抓对了 就把其他人移出去
    if (status) _startMoveOutAnim();
  }

  //重新选人
  void onReChoose(){
    _reverseItemAnim();
    _model.isScrolled = true;
    _model.chooseIndex = null;
    _model.showArrest = false;
    _model.refresh();
  }

  void resetScroller(){
    _model.scrollController?.jumpTo(0);
  }

  void onStartJail(){
    PageConfig.instance.startJailPage(_model.context, people: _model.peopleList[_model.chooseIndex], tag: 'tag_${_model.chooseIndex}');
  }

  void _startMoveOutAnim() {
    _model.itemControllerMap.forEach((key, value) {
      if (key != _model.chooseIndex) value.moveOut?.call();
    });
  }

  void _choosePeople(int index, AnimationController controller) {
    if (_model.chooseIndex == index) {
      _cancelChoose();
      return;
    }

    _reverseItemAnim();

    _model.chooseIndex = index;
    _model.showArrest = true;
    _model.isScrolled = true;
    controller.forward();
    _model.refresh();
  }

  void _scrollCurrentItem(GlobalKey key, int index, VoidCallback callback) {
    RenderBox renderBox = key.currentContext.findRenderObject();
    var moveX = renderBox.localToGlobal(Offset.zero).dx - (MediaQueryData.fromWindow(window).size.width - renderBox.size.width) / 2;

    int time = (moveX.abs() * 3).toInt();
    if (time > 350) time = 350;

    _model.scrollController.animateTo(_model.scrollController.offset + moveX, duration: Duration(milliseconds: time), curve: Curves.ease);

    _scrollerTimer?.cancel();
    _scrollerTimer = Timer(Duration(milliseconds: time + 50), callback);
  }

  void _reverseItemAnim() {
    if (_model.itemControllerMap.containsKey(_model.chooseIndex)) {
      _model.itemControllerMap[_model.chooseIndex]?.controller?.reverse();
    }
  }

  void _cancelChoose() {
    if (_model.chooseIndex == null) return;

    _reverseItemAnim();
    _model.chooseIndex = null;
    _model.showArrest = false;
    _model.isScrolled = true;
    _model.refresh();
  }

  void dispose() {
    _scrollerTimer?.cancel();
    _scrollerTimer = null;
  }
}
