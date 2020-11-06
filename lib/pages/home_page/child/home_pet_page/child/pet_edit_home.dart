import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PetEditHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetSlideAnim(
      tween: Tween<Offset>(begin: Offset(-1, 0), end: Offset.zero),
      child: Container(
        margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 6.5, left: 10.5),
        child: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onExitPet(),
          child: Image.asset(
            R.assetsImagesGameTopBarSetting,
            width: 43,
          ),
        ),
      ),
    );
  }
}
