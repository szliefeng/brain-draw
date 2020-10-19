import 'package:bestBrain/pages/home_page/child/pet_edit_list.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';

import 'pet_edit_tab.dart';

class HomeBottomPetEdit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        PetEditTab(),
        Container(
          color: Colors.white,
          child: SafeArea(
            top: false,
            child: Column(
              children: <Widget>[
                PetEditList(),
                TmpAdMobBanner(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
