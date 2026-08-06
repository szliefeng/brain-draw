import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/pages/pet_grade/pet_grade_bean.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:bestBrain/widgets/tmp_safe_bottom.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

class PetGradePage extends StatefulWidget {
  @override
  _PetGradePageState createState() => _PetGradePageState();
}

class _PetGradePageState extends State<PetGradePage> {
late   List<PetGradeBean> _list;

late   int _petLevel;

  @override
  void initState() {
    super.initState();
    _petLevel = Provider.of<PetModel>(context, listen: false).decorationLevel;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _list = [
      PetGradeBean(image: R.assetsImagesPetGrade1, title: S.of(context).baby),
      PetGradeBean(image: R.assetsImagesPetGrade2, title: S.of(context).kid),
      PetGradeBean(image: R.assetsImagesPetGrade3, title: S.of(context).apprentice),
      PetGradeBean(image: R.assetsImagesPetGrade4, title: S.of(context).juvenile),
      PetGradeBean(image: R.assetsImagesPetGrade5, title: S.of(context).youth),
      PetGradeBean(image: R.assetsImagesPetGrade6, title: S.of(context).talent),
      PetGradeBean(image: R.assetsImagesPetGrade7, title: S.of(context).bachelor),
      PetGradeBean(image: R.assetsImagesPetGrade8, title: S.of(context).mastersDegree),
      PetGradeBean(image: R.assetsImagesPetGrade9, title: S.of(context).phd),
      PetGradeBean(image: R.assetsImagesPetGrade10, title: S.of(context).postdoc),
      PetGradeBean(image: R.assetsImagesPetGrade11, title: S.of(context).professor),
      PetGradeBean(image: R.assetsImagesPetGrade12, title: S.of(context).superman),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(R.assetsImagesSignInBg, fit: BoxFit.cover),
            Align(
              alignment: Alignment.topCenter,
              child: _Top(),
            ),
            Column(children: [
              Expanded(child: _GradeList(list: _list, petLevel: _petLevel)),
              SizedBox(height: 15.w),
              TmpAdMobBanner(),
              TmpSafeBottom(),
            ])
          ],
        ),
      ),
    );
  }
}

class _Top extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55.w,
      child: Stack(
        children: [
          Positioned(
            left: 11.w,
            top: 0,
            bottom: 0,
            child: InkWell(
              onTap: () {
                FeedbackUtil.click();
                Navigator.pop(context);
              },
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              child: Image.asset(R.assetsImagesStoreBack, width: 43.w, height: 43.w),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Text(
              S.of(context).duckGrade,
              style: TextStyle(fontSize: 23.sp, fontWeight: FontWeight.w900, color: Colors.black),
            ),
          )
        ],
      ),
    );
  }
}

class _GradeList extends StatelessWidget {
  const _GradeList({this.list, this.petLevel});

  final List<PetGradeBean>? list;

  final int? petLevel;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: EdgeInsets.only(top: 63.w, left: 15.tws_2, right: 15.tws_2),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 22.tws_2, mainAxisSpacing: 9.tws_2, childAspectRatio: 154 / 196),
        itemCount: list!.length,
        physics: BouncingScrollPhysics(),
        itemBuilder: (_, index) => _GradeItem(
          bean: list![index],
          isLock: petLevel! > index,
          index: index,
        ),
      ),
    );
  }
}

class _GradeItem extends StatelessWidget {
  const _GradeItem({this.bean, this.isLock, this.index});

  final PetGradeBean? bean;

  final bool? isLock;

  final int? index;

  @override
  Widget build(BuildContext context) {
    final petModel = Provider.of<PetModel>(context, listen: false);
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(isLock! ? bean!.image! : R.assetsImagesPetGradeEmpty),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: 146.tws_2,
            height: 43.tws_2,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(isLock! ? R.assetsImagesPetGradeUnlockTitle : R.assetsImagesPetGradeLockTitle))),
            child: Text(
              isLock! ? '${bean!.title}' : 'N0.${petModel.logic.decorationLevel2PetLevel(index! + 1)} ${S.of(context).unlock}',
              style: TextStyle(fontSize: 13.sp, color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        if (isLock!)
          Positioned(
            left: 0,
            right: 0,
            bottom: 32.tws_2,
            child: Container(
              width: 52.tws_2,
              height: 23.tws_2,
              alignment: Alignment.center,
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesPetGradeLevelBg))),
              child: Text(
                'LV.${index! + 1}',
                style: TextStyle(fontSize: 13.sp, color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ),
          )
      ],
    );
  }
}
