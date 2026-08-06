import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameAnswerFlashing extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
      builder: (_, isShow, child) => isShow ? _AnswerFlashing() : SizedBox.shrink(),
      selector: (_, model) => model.baseGame.isCorrect && model.gameProfile?.answerRectScope != null,
    );
  }
}

class _AnswerFlashing extends StatefulWidget {
  @override
  _AnswerFlashingState createState() => _AnswerFlashingState();
}

class _AnswerFlashingState extends State<_AnswerFlashing> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   Animation<double> _animation;

  var _rect = RectScope.zero;

late   GameModel _model;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.ease);

    int _index = 0;
    _animation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        //只闪3次
        if (_index < 3) _controller.reverse();
        _index++;
      } else if (status == AnimationStatus.dismissed) {
        _controller.forward();
      }
    });

    _controller.forward();

    _model = Provider.of<GameModel>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        _rect = _model.baseDrawGame()!.conversionRect!(_model.gameProfile!.answerRectScope!);
      });
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (_, child) => FadeTransition(
        opacity: _animation!,
        child: child,
      ),
      child: Transform.translate(
        offset: Offset(_rect.left, _rect.top),
        child: Image.asset(
          'assets/correct_answer/' + _model.gameProfile!.umentTag + '.png',
          width: _rect.width,
          height: _rect.height,
        ),
      ),
    );
  }
}
