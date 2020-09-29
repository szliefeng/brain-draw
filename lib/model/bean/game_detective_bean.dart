import 'dart:collection';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/utils/build_text.dart';
import 'package:flutter/material.dart';

///大侦探
class GameDetectiveBean {
  final String id; // 唯一 始终不变 用来打点
  final BuildText title; // 案件标题
  final List<BuildText> descList; // 特征描述
  final List<PeopleSvgPath> peopleSvgPathList; // 候选人svg assets路径
  final int answerIndex; // 正确答案 从1开始

  PeopleSvgPath get answerImage => peopleSvgPathList[answerIndex - 1];

  GameDetectiveBean({@required this.id, @required Function buildTitle, @required List<Function> buildDescList, @required this.peopleSvgPathList, @required this.answerIndex})
      : this.title = BuildText(buildTitle),
        this.descList = buildDescList.map((e) => BuildText(e)).toList();
}

final UnmodifiableListView<GameDetectiveBean> gameDetectiveList = UnmodifiableListView<GameDetectiveBean>([
  GameDetectiveBean(
    id: 'case_1',
    buildTitle: () => S.current.detective_title_1,
    buildDescList: [
      () => S.current.detective_desc_1_1,
      () => S.current.detective_desc_1_2,
    ],
    peopleSvgPathList: [
      PeopleSvgPath.name(name: '1_1', normalFace: 2),
      PeopleSvgPath.name(name: '1_2', normalFace: 3),
      PeopleSvgPath.name(name: '1_3', normalFace: 1),
    ],
    answerIndex: 1,
  ),
  GameDetectiveBean(
    id: 'case_2',
    buildTitle: () => S.current.detective_title_2,
    buildDescList: [
      () => S.current.detective_desc_2_1,
      () => S.current.detective_desc_2_2,
      () => S.current.detective_desc_2_3,
    ],
    peopleSvgPathList: [
      PeopleSvgPath.name(name: '2_1', normalFace: 4),
      PeopleSvgPath.name(name: '2_2', normalFace: 2),
      PeopleSvgPath.name(name: '2_3', normalFace: 5),
      PeopleSvgPath.name(name: '2_4', normalFace: 2),
      PeopleSvgPath.name(name: '2_5', normalFace: 2, hasFore: false),
    ],
    answerIndex: 3,
  ),
  GameDetectiveBean(
    id: 'case_3',
    buildTitle: () => S.current.detective_title_3,
    buildDescList: [
      () => S.current.detective_desc_3_1,
      () => S.current.detective_desc_3_2,
    ],
    peopleSvgPathList: [
      PeopleSvgPath.name(name: '3_1', normalFace: 2),
      PeopleSvgPath.name(name: '3_2', normalFace: 3, arrestFace: 2, wrongedFace: 2),
      PeopleSvgPath.name(name: '3_3', normalFace: 2),
      PeopleSvgPath.name(name: '3_4', normalFace: 2),
      PeopleSvgPath.name(name: '3_5', normalFace: 6, arrestFace: 2, wrongedFace: 2),
      PeopleSvgPath.name(name: '3_6', normalFace: 2),
      PeopleSvgPath.name(name: '3_7', normalFace: 2),
      PeopleSvgPath.name(name: '3_8', normalFace: 6, arrestFace: 2, wrongedFace: 2),
    ],
    answerIndex: 5,
  ),
  GameDetectiveBean(
    id: 'case_4',
    buildTitle: () => S.current.detective_title_4,
    buildDescList: [
      () => S.current.detective_desc_4_1,
      () => S.current.detective_desc_4_2,
      () => S.current.detective_desc_4_3,
    ],
    peopleSvgPathList: [
      PeopleSvgPath.name(name: '4_1', normalFace: 10, arrestFace: 2, wrongedFace: 2),
      PeopleSvgPath.name(name: '4_2', normalFace: 4),
      PeopleSvgPath.name(name: '4_3', normalFace: 2),
      PeopleSvgPath.name(name: '4_4', normalFace: 4),
      PeopleSvgPath.name(name: '4_5', normalFace: 6, arrestFace: 2, wrongedFace: 2),
      PeopleSvgPath.name(name: '4_6', normalFace: 1),
      PeopleSvgPath.name(name: '4_7', normalFace: 2),
      PeopleSvgPath.name(name: '4_8', normalFace: 7),
    ],
    answerIndex: 3,
  ),
  GameDetectiveBean(
    id: 'case_5',
    buildTitle: () => S.current.detective_title_5,
    buildDescList: [
      () => S.current.detective_desc_5_1,
      () => S.current.detective_desc_5_2,
      () => S.current.detective_desc_5_3,
    ],
    peopleSvgPathList: [
      PeopleSvgPath.name(name: '5_1', normalFace: 2),
      PeopleSvgPath.name(name: '5_2', normalFace: 2),
      PeopleSvgPath.name(name: '5_3', normalFace: 5),
      PeopleSvgPath.name(name: '5_4', normalFace: 2),
      PeopleSvgPath.name(name: '5_5', normalFace: 7),
      PeopleSvgPath.name(name: '5_6', normalFace: 1),
      PeopleSvgPath.name(name: '5_7', normalFace: 1),
      PeopleSvgPath.name(name: '5_8', normalFace: 4),
    ],
    answerIndex: 4,
  ),
  GameDetectiveBean(
    id: 'case_6',
    buildTitle: () => S.current.detective_title_6,
    buildDescList: [
      () => S.current.detective_desc_6_1,
      () => S.current.detective_desc_6_2,
      () => S.current.detective_desc_6_3,
    ],
    peopleSvgPathList: [
      PeopleSvgPath.name(name: '6_1', normalFace: 6, arrestFace: 2, wrongedFace: 2),
      PeopleSvgPath.name(name: '6_2', normalFace: 2),
      PeopleSvgPath.name(name: '6_3', normalFace: 3),
      PeopleSvgPath.name(name: '6_4', normalFace: 2),
      PeopleSvgPath.name(name: '6_5', normalFace: 7),
      PeopleSvgPath.name(name: '6_6', normalFace: 2),
      PeopleSvgPath.name(name: '6_7', normalFace: 2),
      PeopleSvgPath.name(name: '6_8', normalFace: 3),
    ],
    answerIndex: 6,
  ),
  GameDetectiveBean(
    id: 'case_7',
    buildTitle: () => S.current.detective_title_7,
    buildDescList: [
      () => S.current.detective_desc_7_1,
      () => S.current.detective_desc_7_2,
      () => S.current.detective_desc_7_3,
    ],
    peopleSvgPathList: [
      PeopleSvgPath.name(name: '7_1', normalFace: 2),
      PeopleSvgPath.name(name: '7_2', normalFace: 4),
      PeopleSvgPath.name(name: '7_3', normalFace: 2),
      PeopleSvgPath.name(name: '7_4', normalFace: 2),
      PeopleSvgPath.name(name: '7_5', normalFace: 6),
      PeopleSvgPath.name(name: '7_6', normalFace: 2),
      PeopleSvgPath.name(name: '7_7', normalFace: 2),
      PeopleSvgPath.name(name: '7_8', normalFace: 7),
    ],
    answerIndex: 3,
  ),
  GameDetectiveBean(
    id: 'case_8',
    buildTitle: () => S.current.detective_title_8,
    buildDescList: [
      () => S.current.detective_desc_8_1,
      () => S.current.detective_desc_8_2,
      () => S.current.detective_desc_8_3,
    ],
    peopleSvgPathList: [
      PeopleSvgPath.name(name: '8_1', normalFace: 2),
      PeopleSvgPath.name(name: '8_2', normalFace: 2),
      PeopleSvgPath.name(name: '8_3', normalFace: 8, arrestFace: 3),
      PeopleSvgPath.name(name: '8_4', normalFace: 2),
      PeopleSvgPath.name(name: '8_5', normalFace: 7),
      PeopleSvgPath.name(name: '8_6', normalFace: 2),
      PeopleSvgPath.name(name: '8_7', normalFace: 10, arrestFace: 2, wrongedFace: 2),
      PeopleSvgPath.name(name: '8_8', normalFace: 4),
    ],
    answerIndex: 3,
  ),
  GameDetectiveBean(
    id: 'case_9',
    buildTitle: () => S.current.detective_title_9,
    buildDescList: [
      () => S.current.detective_desc_9_1,
      () => S.current.detective_desc_9_2,
      () => S.current.detective_desc_9_3,
    ],
    peopleSvgPathList: [
      PeopleSvgPath.name(name: '9_1', normalFace: 6, arrestFace: 2, wrongedFace: 2),
      PeopleSvgPath.name(name: '9_2', normalFace: 3),
      PeopleSvgPath.name(name: '9_3', normalFace: 2),
      PeopleSvgPath.name(name: '9_4', normalFace: 4),
      PeopleSvgPath.name(name: '9_5', normalFace: 7),
      PeopleSvgPath.name(name: '9_6', normalFace: 1),
      PeopleSvgPath.name(name: '9_7', normalFace: 10, arrestFace: 2, wrongedFace: 2),
      PeopleSvgPath.name(name: '9_8', normalFace: 7),
    ],
    answerIndex: 7,
  ),
  GameDetectiveBean(
    id: 'case_10',
    buildTitle: () => S.current.detective_title_10,
    buildDescList: [
      () => S.current.detective_desc_10_1,
      () => S.current.detective_desc_10_2,
      () => S.current.detective_desc_10_3,
    ],
    peopleSvgPathList: [
      PeopleSvgPath.name(name: '10_1', normalFace: 3),
      PeopleSvgPath.name(name: '10_2', normalFace: 4),
      PeopleSvgPath.name(name: '10_3', normalFace: 9, arrestFace: 4),
      PeopleSvgPath.name(name: '10_4', normalFace: 2),
      PeopleSvgPath.name(name: '10_5', normalFace: 2),
      PeopleSvgPath.name(name: '10_6', normalFace: 2),
      PeopleSvgPath.name(name: '10_7', normalFace: 2),
      PeopleSvgPath.name(name: '10_8', normalFace: 10, arrestFace: 2, wrongedFace: 2),
    ],
    answerIndex: 3,
  ),
]);
