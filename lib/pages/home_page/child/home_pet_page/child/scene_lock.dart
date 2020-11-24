import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

class SceneLock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: ()=> Provider.of<HomePetModel>(context, listen: false).logic.onNoComplete(),
      child: Image.asset(
        R.assetsImagesIcSceneLockScene,
        width: 63.w,
        height: 63.w,
      ),
    );
  }
}
