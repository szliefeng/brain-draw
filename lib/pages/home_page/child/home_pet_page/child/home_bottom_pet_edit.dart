import 'package:bestBrain/model/provider/pet_edit_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

import 'pet_edit_list.dart';
import 'pet_edit_tab.dart';

class HomeBottomPetEdit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetSlideAnim(
      tween: Tween<Offset>(begin: Offset(0, 1), end: Offset.zero),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => PetEditModel()),
        ],
        child: _PetBottomEdit(),
      ),
    );
  }
}

class _PetBottomEdit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<PetEditModel>(context, listen: false).setContext(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(height: 2.w),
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
