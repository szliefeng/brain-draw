import 'package:bestBrain/model/bean/rich_text_data.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tip_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

class HomePetSpeakTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final petModel = Provider.of<HomePetModel>(context, listen: false);
    return Selector<HomePetModel, bool>(
      builder: (_, showSpeak, child) => showSpeak
          ? Transform.translate(
              offset: Offset(45.tws_1_5, -202.tws_1_5),
              child: TipAnim(
                alignment: Alignment.bottomCenter,
                onUpdateController: (controller) {
                  petModel.setSpeakController(controller);
                },
                onDismiss: () => petModel.logic.hideSpeak(),
                child: _SpeakTip(),
              ),
            )
          : SizedBox.shrink(),
      selector: (_, model) => model.showSpeak,
    );
  }
}

class _SpeakTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 173.w,
      height: 60.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcPetSpeakBg)),
      ),
      alignment: Alignment(0.0, -0.3),
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Selector<PetModel, List<RichTextData>>(
        builder: (_, speak, child) => RichText(
          text: TextSpan(
            children: speak.map((data) => TextSpan(text: data.text, style: TextStyle(color: data.color))).toList(),
            style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
          ),
          textAlign: TextAlign.center,
        ),
        selector: (_, model) => model.speak,
      ),
    );
  }
}
