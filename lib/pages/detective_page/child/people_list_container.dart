import 'dart:ui';

import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:bestBrain/pages/detective_page/child/people_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class PeopleListContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<PeopleChooseModel>(context, listen: false)..setContext(context);

    return Selector<PeopleChooseModel, Tuple2>(
      builder: (_, tuple2, child) => ListView.builder(
        controller: model.scrollController,
        physics: BouncingScrollPhysics(),
        itemBuilder: (_, index) => PeopleItem(index, tuple2.item1[index]),
        itemCount: tuple2.item2,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: (MediaQueryData.fromWindow(window).size.width - 160) / 2),
      ),
      selector: (_, model) => Tuple2(model.peopleList, model.peopleList?.length ?? 0),
    );
  }
}
