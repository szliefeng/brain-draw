import 'dart:ui';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/random_level_list.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

class UserAnswerPage extends StatefulWidget {
  const UserAnswerPage({this.level});

  final int level;

  @override
  _UserAnswerPageState createState() => _UserAnswerPageState();
}

class _UserAnswerPageState extends State<UserAnswerPage> {

  var _count = 0;

  ScrollController _controller;

  List<GameProfileBean> _list;

  @override
  void initState() {
    super.initState();
    _list = [];
    _controller = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      var sp = await SpUtil.instance;
      final level = sp.getInt(SharedPreferencesKeys.customsPass);

      for (var i = 0; i < level; i++) {
        var bean = RandomLevelList.getInstance().getGameBean(i);
        if (bean is GameProfileBean) {
          _list.add(bean);
        }
      }

      setState(() {
        _count = _list.length;
      });

      var currentBean = RandomLevelList.getInstance().getGameBean(widget.level);
      var indexWhere = _list.indexWhere((element) => element.umentTag == currentBean.umentTag);
      _controller.jumpTo(indexWhere.toDouble() * 280.tws_2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomPadding: false,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(R.assetsImagesSignInBg, fit: BoxFit.cover),
            Align(
              alignment: Alignment.topCenter,
              child: _Top(),
            ),
            Positioned(
              top: 72.w,
              left: 30.tws_2,
              right: 30.tws_2,
              bottom: 0,
              child: ListView.builder(
                itemCount: _count,
                itemExtent: 280.tws_2,
                physics: BouncingScrollPhysics(),
                controller: _controller,
                itemBuilder: (_, index) {
                  return _AnswerItem(index: index, answer: _list[index]);
                },
              ),
            ),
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
              S.of(context).userAnswer,
              style: TextStyle(fontSize: 23.sp, fontWeight: FontWeight.w900, color: Colors.black),
            ),
          )
        ],
      ),
    );
  }
}

class _AnswerItem extends StatelessWidget {

  final GameProfileBean answer;

  final int index;

  const _AnswerItem({Key key, this.index, this.answer}) : super(key: key);

  String _getNumberAddZero(int number) {
    assert(number != null);
    if (number < 10) {
      return "0" + number.toString();
    }
    return number.toString();
  }

  String _getAnswer(GameProfileBean bean) {
    String answer;
    if (bean.userAnswer == null) {
      answer = bean.answer[0];
    } else {
      answer = bean.userAnswer;
    }
    return answer.replaceAll(' ', '_');
  }

  @override
  Widget build(BuildContext context) {
    final answerImage = _getAnswer(answer);

    return FutureBuilder(
      future: TranslationHelper.translationAnswer(context, answer.answer[0]),
      initialData: "",
      builder: (_, snap) => Container(
        height: 233.tws_2,
        margin: EdgeInsets.only(bottom: 28.tws_2),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: LimitedBox(
                maxHeight: 26.tws_2,
                maxWidth: 200.tws_2,
                child: Stack(
                  children: [
                    Container(
                      height: 26.tws_2,
                      padding: EdgeInsets.only(left: 30.tws_2, right: 6.tws_2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(10.tws_2)),
                        border: Border.all(color: Colors.black, width: 2.tws_2),
                      ),
                      child: Text(
                        '${snap.data}',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16.sp, color: Color(0xff2b2b2b)),
                      ),
                    ),
                    Container(
                      height: 26.tws_2,
                      width: 28.tws_2,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: Color(0xff9ed564),
                          borderRadius: BorderRadius.all(Radius.circular(10.tws_2)),
                          border: Border.all(color: Colors.black, width: 2.tws_2)),
                      child: Text(
                        '${_getNumberAddZero(index + 1)}',
                        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w900, color: Color(0xff2b2b2b)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.tws_2),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3, crossAxisSpacing: 8.tws_2, mainAxisSpacing: 8.tws_2, childAspectRatio: 1),
                itemCount: 6,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (_, index) => Container(
                  padding: EdgeInsets.all(5.tws_2),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black, width: 2.tws_2),
                    borderRadius: BorderRadius.all(Radius.circular(15.tws_2)),
                  ),
                  child: Image.asset('assets/user_answer/$answerImage${_getNumberAddZero(index + 1)}.png'),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
