import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/widgets/common_top_bar.dart';
import 'package:bestBrain/widgets/reward_light_coin_anim.dart';
import 'package:flutter/material.dart';

Future showRewardSuccessDialog(BuildContext context, {int light, int coin, bool isStore = true}) {
  return showAnimDialog(
    context: context,
    routeName: 'dialog_reward_success',
    barrierColor: Colors.black.withOpacity(0.6),
    builder: (_) => _RewardSuccessDialog(
      light: light,
      coin: coin,
      isStore: isStore,
    ),
  );
}

class _RewardSuccessDialog extends StatelessWidget {
  final int light;
  final int coin;
  final bool isStore;

  _RewardSuccessDialog({this.light, this.coin, this.isStore = true});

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
                offsetY: convertTableWidth(context, 50),
                onComplete: () => Navigator.pop(context),
              ),
            ),
            if (isStore) StoreTopBar(showBack: false) else CommonTopBar(enable: false, showBack: false),
          ],
        ),
      ),
      onWillPop: () async => false,
    );
  }
}
