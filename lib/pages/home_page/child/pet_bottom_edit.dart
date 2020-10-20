import 'package:bestBrain/model/provider/pet_edit_model.dart';
import 'package:bestBrain/pages/home_page/child/pet_edit_list.dart';
import 'package:bestBrain/pages/home_page/child/pet_edit_tab.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';

class PetBottomEdit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Align(
          alignment: Alignment.centerRight,
          child: _Close(),
        ),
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

class _Close extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: ()=> Provider.of<PetEditModel>(context, listen: false).logic.onCloseEdit(),
      child: Container(
        width: 30,
        height: 30,
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(width: 2),
          color: HexColor('#F0504D'),
        ),
        child: Icon(
          Icons.close,
          color: Colors.white,
        ),
      ),
    );
  }
}
