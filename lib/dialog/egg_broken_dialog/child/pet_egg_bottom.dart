import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/widgets/rebound_translate_anim.dart';
import 'package:flutter/material.dart';

import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:provider/provider.dart';

class PetEggBottom extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ReboundTranslationAnim(
      beginDuration: Duration(seconds: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          GestureDetector(
            onTap: () async {
              FeedbackUtil.click();
              umengEvent(name: "dialog_pet_egg_go_see");
              if(Provider.of<RemoteConfigModel>(context,listen: false).petEggBrokenGoSeeType == 1){
                PageConfig.instance.popToHomePetEdit(context);
              }else{
                PageConfig.instance.popToHomePetEditEggBroken(context);
              }
            },
            child: Container(
              width: convertTableWidth(context,140),
              height: convertTableWidth(context,56),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(R.assetsImagesSignInSuccessGoPlay),
                  )),
              child: StrokeTextWidget(
                text: S.of(context).go_see,
                fontWeight: FontWeight.w900,
                fontFamily: "",
                strokeWidth: 4,
                fontSize: 22,
              ),
            ),
          ),
          SizedBox(width: 9),
          GestureDetector(
            onTap: () {
              FeedbackUtil.click();
              umengEvent(name: "dialog_pet_egg_close");
              Navigator.of(context).pop();
            },
            child: Container(
              width: convertTableWidth(context,140),
              height: convertTableWidth(context,56),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(R.assetsImagesCoinsNotEnoughClose),
                  )),
              child: StrokeTextWidget(
                text: S.of(context).egg_broken_no,
                fontWeight: FontWeight.w900,
                fontFamily: "",
                strokeWidth: 4,
                fontSize: 22,
              ),
            ),
          )
        ],
      ),
    );
  }
}
