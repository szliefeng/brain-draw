import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:bestBrain/widgets/common_top_bar.dart';
import 'package:bestBrain/widgets/game_light_num_widget.dart';
import 'package:bestBrain/widgets/reward_light_coin_anim.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const int TYPE_DEFAULT = 0;
const int TYPE_STORE = 1;
const int TYPE_GAME = 2;

Future showRewardSuccessDialog(BuildContext context, {int? light, int? coin, int type = TYPE_DEFAULT}) {
  return showAnimDialog(
    context: context,
    routeName: 'dialog_reward_success',
    barrierColor: Colors.black.withOpacity(0.6),
    builder: (_) => _RewardSuccessDialog(
      light: light,
      coin: coin,
      type: type,
    ),
  );
}

class _RewardSuccessDialog extends StatelessWidget {
  final int? light;
  final int? coin;
  final int type;

  _RewardSuccessDialog({this.light, this.coin, this.type = TYPE_DEFAULT});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      child: BaseDialog(
        child: Stack(
          children: <Widget>[
            Align(
              alignment: Alignment(0, -0.1),
              child: RewardLightCoinAnim(
                light: light,
                coin: coin,
                offsetY: 50.tws_1_5,
                onComplete: () => Navigator.pop(context),
              ),
            ),
            if (type == TYPE_STORE) StoreTopBar(showBack: false) else if (type == TYPE_GAME) _GameTopBar() else CommonTopBar(enable: false, showBack: false),
          ],
        ),
      ),
      onWillPop: () async => false,
    );
  }
}

class _GameTopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66.w,
      alignment: Alignment(1, -0.55),
      padding: EdgeInsets.only(right: 14.w),
      child: GameLightNumWidget(isClick: false),
    );
  }
}
