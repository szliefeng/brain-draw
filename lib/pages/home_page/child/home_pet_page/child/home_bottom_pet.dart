import 'package:bestBrain/model/provider/pet_edit_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_bottom_edit.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_bottom_tab.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class HomeBottomPet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetSlideAnim(
      tween: Tween<Offset>(begin: Offset(0, 1), end: Offset.zero),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => PetEditModel()),
        ],
        child: _HomeBottomPet(),
      ),
    );
  }
}

class _HomeBottomPet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<PetEditModel>(context, listen: false).setContext(context);

    return Selector<PetEditModel, bool>(
      builder: (_, isEdit, child) => AnimatedSwitcher(
        transitionBuilder: (child, transitions) => SlideTransition(
          child: child,
          position: transitions.drive(Tween<Offset>(begin: Offset(0, 1), end: Offset.zero)),
        ),
        duration: const Duration(milliseconds: 250),
        switchInCurve: Curves.ease,
        child: Container(
          key: ValueKey(isEdit),
          height: 300.w,
          alignment: Alignment.bottomCenter,
          child: isEdit ? PetBottomEdit() : PetBottomTab(),
        ),
      ),
      selector: (_, model) => model.isEdit,
    );
  }
}
