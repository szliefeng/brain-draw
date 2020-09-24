import 'dart:collection';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/utils/build_text.dart';
import 'package:flutter/material.dart';

///大侦探
class GameDetectiveBean {
  final String id; // 唯一 始终不变 用来打点
  final BuildText title; // 案件标题
  final List<BuildText> descList; // 特征描述
  final List<String> peopleSvgPathList; // 候选人svg assets路径
  final int answerIndex; // 正确答案 从1开始

  String get answerImage => peopleSvgPathList[answerIndex - 1];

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
    peopleSvgPathList: List.generate(3, (index) => 'assets/people/1_${index + 1}.svg').toList(),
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
    peopleSvgPathList: List.generate(5, (index) => 'assets/people/2_${index + 1}.svg').toList(),
    answerIndex: 3,
  ),
  GameDetectiveBean(
    id: 'case_3',
    buildTitle: () => S.current.detective_title_3,
    buildDescList: [
      () => S.current.detective_desc_3_1,
      () => S.current.detective_desc_3_2,
    ],
    peopleSvgPathList: List.generate(8, (index) => 'assets/people/3_${index + 1}.svg').toList(),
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
    peopleSvgPathList: List.generate(8, (index) => 'assets/people/4_${index + 1}.svg').toList(),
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
    peopleSvgPathList: List.generate(8, (index) => 'assets/people/5_${index + 1}.svg').toList(),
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
    peopleSvgPathList: List.generate(8, (index) => 'assets/people/6_${index + 1}.svg').toList(),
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
    peopleSvgPathList: List.generate(8, (index) => 'assets/people/7_${index + 1}.svg').toList(),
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
    peopleSvgPathList: List.generate(8, (index) => 'assets/people/8_${index + 1}.svg').toList(),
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
    peopleSvgPathList: List.generate(8, (index) => 'assets/people/9_${index + 1}.svg').toList(),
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
    peopleSvgPathList: List.generate(8, (index) => 'assets/people/10_${index + 1}.svg').toList(),
    answerIndex: 3,
  ),
]);
