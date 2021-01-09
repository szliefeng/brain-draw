import 'package:bestBrain/model/provider/home_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_detective_page/home_detective_page.dart';
import 'home_main_line_list_page/main_line_list_page.dart';
import 'home_pet_page/home_pet_page.dart';
import 'home_story_list_page/home_story_list_page.dart';

class HomeIndexStack extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, int>(
      builder: (_, page, child) => IndexedStack(
        index: page,
        children: <Widget>[
          HomePetPage(),
          HomeMainLineListPage(),
          HomeStoryListPage(),
          HomeDetectivePage(),
        ],
      ),
      selector: (_, model) => model.page,
    );
  }
}
