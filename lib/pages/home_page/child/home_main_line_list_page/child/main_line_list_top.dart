import 'package:bestBrain/model/provider/home_main_line_list_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

import '../../home_top.dart';

class MainLineListTop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeMainLineListModel, bool>(
      selector: (context, model) => model.isShrinkageTopBar,
      builder: (context, isShrinkage, child) => AnimatedContainer(
        duration: Duration(milliseconds: 250),
        alignment: Alignment.center,
        height: isShrinkage ? 0 : 44.w,
        child: child,
      ),
      child: HomeTop(),
    );
  }
}
