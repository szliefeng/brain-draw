import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/setting_dialog_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class SettingLanguageListWidget extends StatefulWidget {
  @override
  __LanguageListWidgetState createState() => __LanguageListWidgetState();
}

class __LanguageListWidgetState extends State<SettingLanguageListWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingDialogModel>(
      builder: (context, model, child) {
        return Container(
          alignment: Alignment.center,
          constraints: BoxConstraints(maxHeight: safetyHeight),
          padding: EdgeInsets.symmetric(vertical: 30.w),
          child: _Language(model: model),
        );
      },
    );
  }
}

class _Language extends StatelessWidget {
  _Language({this.model});

  final SettingDialogModel model;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 346.w,
      height: 557.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: AspectRatio(
              aspectRatio: 346 / 513,
              child: Stack(
                children: [
                  Positioned.fill(child: Image.asset(R.assetsImagesSettingLanguageBg, fit: BoxFit.contain)),
                  Align(
                    alignment: Alignment(0, -0.94),
                    child: Container(
                      height: 45.w,
                      alignment: Alignment.center,
                      child: Text(
                        S.of(context).setting_language,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 24.sp, color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment(0.0, 0.35),
                    child: GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.only(left: 30.w, right: 35.w),
                      itemCount: model.languageList.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, crossAxisSpacing: 14.w, mainAxisSpacing: 15.w, childAspectRatio: 134 / 43),
                      itemBuilder: (context, index) => AnimatedSwitcher(
                        key: ValueKey(model.languageList[index]),
                        duration: Duration(milliseconds: 200),
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                        child: GestureDetector(
                          onTap: () {
                            FeedbackUtil.click();
                            umengEvent(name: "select_brush", label: model.languageList[index].languageName);
                            model.changeLanguage(context, index);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    image: AssetImage(model.languageList[index].isSelect
                                        ? R.assetsImagesSettingLanguageSelectBg
                                        : R.assetsImagesSettingLanguageUnselectBg))),
                            alignment: Alignment.center,
                            child: Text(
                              model.languageList[index].languageName,
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp, color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          ClickScaleWidget(
              onTap: () {
                umengEvent(name: "setting_language_back");
                FeedbackUtil.click();
                model.changeShowStatus();
              },
              width: 44.w,
              height: 44.w,
              scale: 0.9,
              child: Image.asset(R.assetsImagesSettingLanguageBack, width: 44.w, height: 44.w)),
        ],
      ),
    );
  }
}
