import 'dart:collection';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/utils/build_text.dart';
import 'package:flutter/material.dart';

///大侦探
class GameDetectiveBean {
  final String id;
  final BuildText title;
  final List<BuildText> descList;
  final List<String> peopleSvgPathList;
  final int answerIndex;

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
      'assets/people/1_1.svg',
      'assets/people/1_2.svg',
      'assets/people/1_3.svg',
    ],
    answerIndex: 0,
  ),
  GameDetectiveBean(
    id: 'case_2',
    buildTitle: () => S.current.detective_title_2,
    buildDescList: [
      () => S.current.detective_desc_2_1,
      () => S.current.detective_desc_2_2,
    ],
    peopleSvgPathList: [
      'assets/people/1_2.svg',
      'assets/people/1_1.svg',
      'assets/people/1_2.svg',
      'assets/people/1_3.svg',
    ],
    answerIndex: 3,
  ),
]);
