import 'package:bestBrain/model/provider/pet_edit_model.dart';
import 'package:bestBrain/pages/home_page/child/pet_edit_list.dart';
import 'package:bestBrain/pages/home_page/child/pet_edit_tab.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PetBottomEdit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(height: 2),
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
