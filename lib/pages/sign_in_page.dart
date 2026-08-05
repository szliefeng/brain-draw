import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/sign_in_bean.dart';
import 'package:bestBrain/model/provider/sign_in_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/widgets/common_top_bar.dart';
import 'package:bestBrain/widgets/over_scroll_behavior.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

class SignInPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          alignment: Alignment.center,
          children: <Widget>[
            Image.asset(R.assetsImagesSignInBg, fit: BoxFit.cover),
            Align(
                alignment: Alignment.topCenter,
                child: CommonTopBar(
                  onBack: () {
                    FeedbackUtil.click();
                    Navigator.pop(context);
                  },
                )),
            Positioned(top: 49.tws_1_5 + 15.tws_1_5, bottom: bottomAdHeight + 10.tws_1_5, child: SignInWidget()),
          ],
        ),
      ),
    );
  }
}

class SignInWidget extends StatefulWidget {
  @override
  _SignInWidgetState createState() => _SignInWidgetState();
}

class _SignInWidgetState extends State<SignInWidget> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<SignInModel>(context, listen: false).initSignInList();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SignInModel>(
      builder: (context, model, child) => Container(
        width: 332.tws_1_5,
        height: 448.tws_1_5,
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SignInGridWidget(),
            SizedBox(
              height: 14.tws_1_5,
            ),
            SignInSevenDayWidget()
          ],
        ),
      ),
    );
  }
}

class SignInGridWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OverScroll(
      child: GridView.builder(
          shrinkWrap: true,
          itemCount: 6,
          physics: ClampingScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, crossAxisSpacing: 10.tws_1_5, mainAxisSpacing: 18.tws_1_5, childAspectRatio: 104 / 139),
          itemBuilder: (context, index) => InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () {
                Provider.of<SignInModel>(context, listen: false).signIn(index, context);
              },
              child: SignInGridItemWidget(index))),
    );
  }
}

class SignInGridItemWidget extends StatefulWidget {
  final int index;

  SignInGridItemWidget(this.index);

  @override
  _SignInGridItemWidgetState createState() => _SignInGridItemWidgetState();
}

class _SignInGridItemWidgetState extends State<SignInGridItemWidget> {
  String _signInItemBg(SignInState state) {
    if (state == SignInState.signIn) {
      ///已获得
      return R.assetsImagesSignInObtainBg;
    } else if (state == SignInState.stay) {
      ///待签到
      return R.assetsImagesSignInStayBg;
    } else {
      ///未解锁
      return R.assetsImagesSignInBanBg;
    }
  }

  Widget _signInBottomWidget(SignInState state) {
    if (state == SignInState.signIn) {
      ///已获得
      return Transform.translate(
        offset: Offset(0.0, 5.tws_1_5),
        child: Image.asset(
          R.assetsImagesSignInObtainTick,
          width: 41.tws_1_5,
          height: 32.tws_1_5,
          fit: BoxFit.contain,
        ),
      );
    } else if (state == SignInState.stay) {
      ///待签到
      return StrokeTextWidget(
        text: S.of(context).receive,
        fontSize: 14.sp_1_5,
        fontWeight: FontWeight.w800,
      );
    } else {
      ///未解锁
      return Image.asset(
        R.assetsImagesSignInLock,
        width: 17.tws_1_5,
        height: 20.tws_1_5,
        fit: BoxFit.contain,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<SignInModel>(context, listen: false);
    var signBean = model.signList[widget.index];
    debugPrint("sss --> ${signBean.coin}");
    return Stack(
      children: <Widget>[
        Positioned.fill(
            child: Image.asset(
          _signInItemBg(signBean.state),
          fit: BoxFit.contain,
        )),
        Align(
          alignment: Alignment.topCenter,
          child: Container(
            height: 26.tws_1_5,
            alignment: Alignment.center,
            child: Text(
              S.of(context).signInIndexDay(widget.index + 1),
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 14.sp_1_5),
            ),
          ),
        ),
        Align(
          alignment: Alignment(0.0, -0.15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Image.asset(
                    R.assetsImagesStoreLightPic,
                    width: 31.tws_1_5,
                    height: 31.tws_1_5,
                    fit: BoxFit.contain,
                  ),
                  StrokeTextWidget(
                    text: "+${signBean.awardNum}",
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp_1_5,
                    strokeWidth: 0,
                    secondColor: Colors.black,
                  )
                ],
              ),
              SizedBox(height: 2.tws_1_5),
              Visibility(
                visible: signBean.coin != null,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Image.asset(
                      R.assetsImagesStoreCoinPic,
                      width: 31.tws_1_5,
                      height: 31.tws_1_5,
                      fit: BoxFit.contain,
                    ),
                    StrokeTextWidget(
                      text: "+${signBean.coin}",
                      fontWeight: FontWeight.w500,
                      fontSize: 18.sp_1_5,
                      strokeWidth: 0,
                      secondColor: Colors.black,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment(0.0, 0.92),
          child: Container(
              height: signBean.state == SignInState.signIn ? 50.tws_1_5 : 40.tws_1_5,
              alignment: Alignment.center,
              child: _signInBottomWidget(signBean.state)),
        )
      ],
    );
  }
}

class SignInSevenDayWidget extends StatelessWidget {
  String _signInBg(SignInState state) {
    if (state == SignInState.signIn) {
      ///已获得
      return R.assetsImagesSignIn7DaySigninBg;
    } else if (state == SignInState.stay) {
      ///待签到
      return R.assetsImagesSignIn7DayStayBg;
    } else {
      ///未解锁
      return R.assetsImagesSignIn7DayBanBg;
    }
  }

  String _signInGift(SignInState state) {
    if (state == SignInState.signIn) {
      ///已获得
      return R.assetsImagesSignIn7SigninGift;
    } else if (state == SignInState.ban) {
      return R.assetsImagesSignIn7BanGift;
    } else {
      return R.assetsImagesSignIn7StayGift;
    }
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<SignInModel>(context, listen: false);
    var signInBean = model.signList.last;

    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        Provider.of<SignInModel>(context, listen: false).signIn(6, context);
      },
      child: AspectRatio(
        aspectRatio: 332 / 136,
        child: Stack(
          children: <Widget>[
            Positioned(
                left: 0,
                right: 0,
                top: 0,
                bottom: 10.tws_1_5,
                child: Image.asset(_signInBg(signInBean.state), fit: BoxFit.contain)),
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                height: 26.tws_1_5,
                alignment: Alignment.center,
                child: Text(
                  S.of(context).signInIndexDay(7),
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 14.sp_1_5),
                ),
              ),
            ),
            signInBean.state == SignInState.signIn
                ? Align(
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Image.asset(
                          R.assetsImagesStoreLightPic,
                          width: 52.tws_1_5,
                          height: 52.tws_1_5,
                          fit: BoxFit.contain,
                        ),
                        StrokeTextWidget(
                          text: "+${signInBean.awardNum}",
                          fontWeight: FontWeight.w500,
                          fontSize: 30.sp_1_5,
                          strokeWidth: 0,
                          secondColor: Colors.black,
                        ),
                        SizedBox(width: 25.tws_1_5),
                        Image.asset(
                          R.assetsImagesStoreCoinPic,
                          width: 52.tws_1_5,
                          height: 52.tws_1_5,
                          fit: BoxFit.contain,
                        ),
                        StrokeTextWidget(
                          text: "+${signInBean.coin}",
                          fontWeight: FontWeight.w500,
                          fontSize: 30.tws_1_5,
                          strokeWidth: 0,
                          secondColor: Colors.black,
                        ),
                      ],
                    ),
                  )
                : Align(
                    alignment: Alignment(0.0, 0.3),
                    child: Image.asset(
                      R.assetsImagesSignIn7BanGift,
                      width: 61.tws_1_5,
                      height: 71.tws_1_5,
                      fit: BoxFit.contain,
                    ),
                  ),
            Align(
              alignment: Alignment(0.55, 1.0),
              child: Visibility(
                  visible: signInBean.state == SignInState.signIn ? true : false,
                  child: Image.asset(R.assetsImagesSignInObtainTick, width: 60.tws_1_5, height: 46.tws_1_5, fit: BoxFit.contain)),
            )
          ],
        ),
      ),
    );
  }
}
