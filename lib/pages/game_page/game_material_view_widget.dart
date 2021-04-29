import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/utils/image_cache_utils.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MaterialView extends StatefulWidget {
  final BaseGameBean _baseBean;

  final bool isGameCorrect;

  final GameModel model;

  final Key key;

  MaterialView(this._baseBean, this.isGameCorrect, {this.model, this.key}) : super(key: key);

  @override
  _MaterialViewState createState() => _MaterialViewState();
}

class _MaterialViewState extends State<MaterialView> {

  @override
  void dispose() {

    var animationEffect;

    if (widget._baseBean is GameProfileBean) {
      animationEffect = (widget._baseBean as GameProfileBean).animationEffect;
    } else if (widget._baseBean is EraseBean) {
      animationEffect = (widget._baseBean as EraseBean).animationEffect;
    }

    if(GameHelper.isFlrAnimation(animationEffect)){
      rootBundle.evict(animationEffect);
    }
    clearMemoryImageCache();

    debugPrint('MaterialView dispose:  $animationEffect');

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var animationEffect;

    if (widget._baseBean is GameProfileBean) {
      animationEffect = (widget._baseBean as GameProfileBean).animationEffect;
    } else if (widget._baseBean is EraseBean) {
      animationEffect = (widget._baseBean as EraseBean).animationEffect;
    }

    return GameHelper.isFlrAnimation(animationEffect)
        ? FlareActor(
            animationEffect,
            alignment: Alignment.center,
            fit: BoxFit.cover,
            animation: widget.isGameCorrect ? "2" : "1",
            antialias: false,
          )
        : SizedBox.expand(
            child: Image.asset(
              _getEffectName(context, animationEffect),
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          );
  }

  String _getEffectName(BuildContext context, String animationEffect) {
    if (widget.model != null && widget.isGameCorrect && !widget.model.isEraseMode && widget.model.baseDrawGame().multipleAnswerModel.multipleAnswer != null) {
      return widget.model.baseDrawGame().multipleAnswerModel.multipleAnswer.correctEffect;
    } else {
      if (!widget.isGameCorrect) {
        // 预加载正确的图
        precacheImage(AssetImage(GameHelper.replaceEffect(animationEffect)), context);
      }

      return widget.isGameCorrect ? GameHelper.replaceEffect(animationEffect) : animationEffect;
    }
  }
}
