import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/pages/game_page/game_top_bar_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/rebound_scale_anim.dart';
import 'package:bestBrain/widgets/rebound_translate_anim.dart';
import 'package:bestBrain/widgets/reward_light_anim.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future showRewardLightDialog(BuildContext context, {int count = 2}) {
  return showAnimDialog(
    context: context,
    routeName: 'dialog_reward_light',
    barrierColor: Colors.black.withOpacity(0.76),
    builder: (_) => _RewardLightDialog(count),
  );
}

class _RewardLightDialog extends StatefulWidget {

  final int count;

  _RewardLightDialog(this.count);

  @override
  __RewardLightDialogState createState() => __RewardLightDialogState();
}

class __RewardLightDialogState extends State<_RewardLightDialog> {
  bool _status = false;

  @override
  Widget build(BuildContext context) {
    return BaseDialog(
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Align(
            alignment: Alignment.topRight,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 1100),
              child: _status ? StoreNumWidget(isClick: true) : Container(),
            ),
          ),
          Align(
            alignment: Alignment(0, -0.2),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              switchInCurve: Curves.ease,
              switchOutCurve: Curves.ease,
              transitionBuilder: (child, anim) => ScaleTransition(
                scale: anim,
                child: child,
              ),
              child: _status ? _light() : _bag(),
            ),
          ),
          Align(
            alignment: Alignment(0,0.6),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 150),
              child: _status ? Container() : _obtain(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bag() {
    return ReboundScaleAnim(
      child: Image.asset(
        R.assetsImagesRewardBag,
        width: 235,
      ),
    );
  }

  Widget _light() {
    return Container(
      width: 235,
      height: 235,
      child: RewardLightAnimGroup(
        count: widget.count,
        onUpdate: () => Provider.of<GlobalModel>(context, listen: false).logic.increaseTipCount(1, isUpdate: false),
        onComplete: () => Navigator.pop(context),
      ),
    );
  }

  Widget _obtain() {
    return ReboundTranslationAnim(
      beginOffset: Offset(0, 20),
      opacityDuration: const Duration(milliseconds: 200),
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () {
          setState(() {
            _status = !_status;
          });
        },
        child: Container(
          width: 220,
          height: 85,
          alignment: Alignment(0.0,-0.1),
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(R.assetsImagesRatingDialogGoNow)),
          ),
          child: StrokeTextWidget(
            text: S.of(context).open,
            fontWeight: FontWeight.w900,
            fontFamily: getFamilyName(context),
            fontSize: 24,
          ),
        ),
      ),
    );
  }
}
