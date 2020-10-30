import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';

class PetContinue extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, bool>(
      builder: (_, isShowPetContinue, child) => isShowPetContinue ? _PetContinue() : SizedBox.shrink(),
      selector: (_, model) => model.isShowPetContinue,
    );
  }
}

class _PetContinue extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 231,
      height: 78,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcPetLevelProgressBg), fit: BoxFit.fill),
      ),
      padding: EdgeInsets.only(bottom: 13, right: 15, left: 15),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _TipText(),
          ),
          _Continue(),
        ],
      ),
    );
  }
}

class _TipText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(5),
        child: Text(
          S.of(context).pet_continue,
          style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _Continue extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onContinue(),
      child: Image.asset(
        R.assetsImagesIcNotificationNext,
        width: 37,
        height: 47,
      ),
    );
  }
}
