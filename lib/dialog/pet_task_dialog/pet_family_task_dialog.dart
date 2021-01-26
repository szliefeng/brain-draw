import 'package:bestBrain/dialog/pet_task_dialog/family_task_item.dart';
import 'package:bestBrain/dialog/pet_task_dialog/pet_task_model.dart';
import 'package:bestBrain/dialog/pet_task_dialog/special_task_item.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

Future showPetFamilyTaskDialog(BuildContext context) async {
  return await showScaleReboundDialog(
    routeName: "dialog_pet_family_task",
    context: context,
    builder: (context) => WillPopScope(
      child: _PetFamilyTask(),
      onWillPop: () async => false,
    ),
  );
}

class _PetFamilyTask extends StatefulWidget {
  @override
  __PetFamilyTaskState createState() => __PetFamilyTaskState();
}

class __PetFamilyTaskState extends State<_PetFamilyTask> {

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    Provider.of<PetTaskModel>(context, listen: false).initData(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: SizedBox(
          width: 330.w,
          height: 527.w,
          child: Stack(
            children: [
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: 330.w,
                  height: 501.w,
                  decoration: BoxDecoration(
                    color: Color(0xffF1F1F1),
                    borderRadius: BorderRadius.all(Radius.circular(27.w)),
                    border: Border.all(color: Colors.black, width: 2.w),
                  ),
                  child: Consumer<PetTaskModel>(
                    builder: (_, model, child) => Stack(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 30.w, bottom: 10.w),
                          child: CustomScrollView(
                            shrinkWrap: true,
                            physics: BouncingScrollPhysics(),
                            slivers: [
                              model.familyTask != null
                                  ? SliverList(
                                      delegate: SliverChildBuilderDelegate((_, index) {
                                        final petTaskDb = model.familyTask[index];
                                        final petTaskBean = model.getPetTaskBean(petTaskDb.taskName);
                                        return FamilyTaskItem(bean: petTaskBean, db: petTaskDb);
                                      }, childCount: 3),
                                    )
                                  : SliverToBoxAdapter(child: SizedBox.shrink()),
                              SliverToBoxAdapter(
                                child: Padding(padding: EdgeInsets.symmetric(vertical: 12.w), child: _SpecialTaskTitle()),
                              ),
                              model.specialTask != null
                                  ? SliverList(
                                      delegate: SliverChildBuilderDelegate((_, index) {
                                        final petTaskDb = model.specialTask[index];
                                        final petTaskBean = model.getPetTaskBean(petTaskDb.taskName);
                                        return SpecialTaskItem(bean: petTaskBean, db: petTaskDb);
                                      }, childCount: 3),
                                    )
                                  : SliverToBoxAdapter(child: SizedBox.shrink()),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.topCenter,
                          child: Transform.translate(offset: Offset(0.0, -17.w), child: _TopTitle()),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: Transform.translate(offset: Offset(2.w, 0.w), child: _Close()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 147.w,
      height: 41.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetTaskTopTitleBg))),
      child: Text(
        S.of(context).familyTasks,
        maxLines: 1,
        overflow: TextOverflow.fade,
        style: TextStyle(fontSize: 18.sp, color: Colors.black, fontWeight: FontWeight.w900),
      ),
    );
  }
}

class _SpecialTaskTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      height: 25.w,
      child: Row(
        children: [
          Container(height: 2.w, color: Colors.black, width: 84.w),
          Expanded(
              child: Center(
            child: Text(
              S.of(context).specialTask,
              style: TextStyle(fontSize: 16.sp, color: Colors.black, fontWeight: FontWeight.w900),
            ),
          )),
          Container(height: 2.w, color: Colors.black, width: 84.w),
        ],
      ),
    );
  }
}

class _Close extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (event) {
        Navigator.of(context).pop();
      },
      child: Container(
          padding: EdgeInsets.all(10.w),
          child: Image.asset(R.assetsImagesPetTaskDialogClose, width: 34.w, height: 34.w)),
    );
  }
}
