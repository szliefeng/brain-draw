import 'dart:async';
import 'dart:ui';

import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';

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
      _cancelChoose();
    });
  }

  void choosePeople(GlobalKey key, int index, AnimationController controller) {
    _scrollCurrentItem(key, index, () => _choosePeople(index, controller));
  }

  void arrest() {
    if(_model.chooseIndex == null) return;

    //判断是否成功
    if(_model.chooseIndex == _model.answerIndex){
      showToast('逮捕 ${_model.chooseIndex}, 正确');
    }else{
      showToast('逮捕 ${_model.chooseIndex}, 错误');
    }
  }

  void _choosePeople(int index, AnimationController controller) {
    if (_model.chooseIndex == index) {
      _cancelChoose();
      return;
    }

    if (_model.itemAnimControllerMap.containsKey(_model.chooseIndex)) {
      _model.itemAnimControllerMap[_model.chooseIndex]?.reverse();
    }

    _model.chooseIndex = index;
    controller.forward();
    _model.refresh();
  }

  void _scrollCurrentItem(GlobalKey key, int index, VoidCallback callback) {
    RenderBox renderBox = key.currentContext.findRenderObject();
    var moveX = renderBox.localToGlobal(Offset.zero).dx - (MediaQueryData.fromWindow(window).size.width - 160) / 2;

    int time = (moveX.abs() * 1.5).toInt();
    if (time > 250) time = 250;

    _model.scrollController.animateTo(_model.scrollController.offset + moveX, duration: Duration(milliseconds: time), curve: Curves.ease);

    _scrollerTimer?.cancel();
    _scrollerTimer = Timer(Duration(milliseconds: time + 50), callback);
  }

  void _cancelChoose() {
    if (_model.chooseIndex == null) return;

    if (_model.itemAnimControllerMap.containsKey(_model.chooseIndex)) {
      _model.itemAnimControllerMap[_model.chooseIndex]?.reverse();
    }
    _model.chooseIndex = null;
    _model.refresh();
  }

  void dispose() {
    _scrollerTimer?.cancel();
    _scrollerTimer = null;
  }
}
