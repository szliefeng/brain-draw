import 'dart:ui';

import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:bestBrain/pages/detective_page/child/people_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PeopleListContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<PeopleChooseModel>(context, listen: false)..setContext(context);

    return Selector<PeopleChooseModel, Tuple3>(
      builder: (_, tuple3, child) => OverflowBox(
        maxHeight: MediaQueryData.fromWindow(window).size.height,
        child: ListView.builder(
          controller: model.scrollController,
          physics: tuple3.item3 ? BouncingScrollPhysics() : NeverScrollableScrollPhysics(),
          itemBuilder: (_, index) => PeopleItem(index, tuple3.item1[index]),
          itemCount: tuple3.item2,
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: (MediaQueryData.fromWindow(window).size.width - 179.w) / 2),
        ),
      ),
      selector: (_, model) => Tuple3(model.peopleList, model.peopleList?.length ?? 0, model.isScrolled),
    );
  }
}
