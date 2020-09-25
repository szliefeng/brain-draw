import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';

class MaterialView extends StatefulWidget {
  final GameProfileBean _gameProfileBean;

  final bool isGameCorrect;

  final bool isPause;

  MaterialView(this._gameProfileBean, this.isGameCorrect, {this.isPause = false});

  @override
  _MaterialViewState createState() => _MaterialViewState();
}

class _MaterialViewState extends State<MaterialView> {
  bool _isFlrAnimation(String name) {
    var last = name.split(".").last;
    if (last == "flr") {
      return true;
    }
    return false;
  }

  String _replaceEffect(String effect) {
    return effect.replaceAll("normal", "correct");
  }

  @override
  Widget build(BuildContext context) {
    return _isFlrAnimation(widget._gameProfileBean?.animationEffect)
        ? FlareActor(
            widget._gameProfileBean?.animationEffect,
            alignment: Alignment.center,
            fit: BoxFit.cover,
            isPaused: widget.isPause,
            animation: widget.isGameCorrect ? "2" : "1",
            antialias: false,
          )
        : AnimatedSwitcher(
            duration: Duration(milliseconds: 150),
            transitionBuilder: (child, transitions) {
              return FadeTransition(
                opacity: transitions,
                child: child,
              );
            },
            child: SizedBox.expand(
              key: ValueKey(widget.isGameCorrect
                  ? _replaceEffect(widget._gameProfileBean?.animationEffect)
                  : widget._gameProfileBean?.animationEffect),
              child: Image.asset(
                  widget.isGameCorrect
                      ? _replaceEffect(widget._gameProfileBean?.animationEffect)
                      : widget._gameProfileBean?.animationEffect,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                  alignment: Alignment.center),
            ),
          );
  }
}
