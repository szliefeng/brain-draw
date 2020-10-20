import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/pages/game_page/game_top_bar_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/rebound_scale_anim.dart';
import 'package:bestBrain/widgets/reward_light_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future showRewardLightDialog(BuildContext context, {int count = 2, VoidCallback onNext,bool isHideBag = false}) {
  return showAnimDialog(
    context: context,
    routeName: 'dialog_reward_light',
    barrierColor: Colors.black.withOpacity(0.76),
    builder: (_) => _RewardLightDialog(count, onNext,isHideBag),
  );
}

class _RewardLightDialog extends StatefulWidget {
  final int count;

  final VoidCallback onNext;

  final bool isHideBag;

  _RewardLightDialog(this.count, this.onNext,this.isHideBag);

  @override
  __RewardLightDialogState createState() => __RewardLightDialogState();
}

class __RewardLightDialogState extends State<_RewardLightDialog> {
  bool _status = false;

  @override
  void initState() {
    super.initState();
    _status = widget.isHideBag;
  }

  @override
  Widget build(BuildContext context) {
    return BaseDialog(
      child: Stack(
        alignment: Alignment.center,
        fit: StackFit.expand,
        children: <Widget>[
          Align(
            alignment: Alignment.topRight,
            child: Container(
              height: 66,
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment(1.0, -0.55),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: _status ? StoreNumWidget() : Container(width: 10, height: 10),
                    ),
                  ),
                ],
              ),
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
      callback: () {
        setState(() {
          _status = !_status;
        });
      },
    );
  }

  Widget _light() {
    return Container(
      width: 235,
      height: 235,
      child: RewardLightAnimGroup(
        count: widget.count,
        onUpdate: () => Provider.of<PlayerModel>(context, listen: false).logic.addLight(1),
        onComplete: () {
          Navigator.pop(context);

          if(widget.onNext != null){
            widget.onNext();
            return;
          }
        },
        isHideBag: widget.isHideBag,
      ),
    );
  }
}
