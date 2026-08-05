import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';

class GameCongratulationsWidget extends StatelessWidget {
  const GameCongratulationsWidget(this.isShow, {this.onDismiss, Key? key}) : super(key: key);

  final bool isShow;

  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    return isShow
        ? FlareActor(
            "assets/animations/congratulations.flr",
            alignment: Alignment.center,
            fit: BoxFit.cover,
            animation: "congratulations",
            antialias: true,
            callback: (name){
              if(name == "congratulations"){
                onDismiss?.call();
              }
            },
          )
        : SizedBox.shrink();
  }
}
