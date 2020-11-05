import 'package:bestBrain/model/provider/home_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePetTap extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, bool>(
      builder: (_, isPetEditPage, child) => IgnorePointer(
        ignoring: isPetEditPage,
        child: child,
      ),
      selector: (_, model) => model.isPetEditPage,
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onEnterPet(),
      ),
    );
  }
}
