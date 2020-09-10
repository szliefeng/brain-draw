import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TopCartoon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GlobalModel,bool>(
      selector: (context, model) => model.isShowCartoon,
      builder: (context, isShowCartoon, child) => Visibility(
        visible: isShowCartoon,
        child: Image.asset(
          R.assetsImagesGameTopBarCartoon,
          width: 108,
          height: 92,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
