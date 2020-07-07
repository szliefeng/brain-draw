import 'package:flutter/material.dart';

enum DialogAnimType {
  inFromTop,
  inFromLeft,
  inFromRight,
  inFromBottom,
  fadeIn,
  scale,
}

Future<T> showAnimDialog<T>(
    {@required
        BuildContext context,
    bool barrierDismissible = false,
    Color barrierColor = Colors.black54,
    @Deprecated('Instead of using the "child" argument, return the child from a closure '
        'provided to the "builder" argument. This will ensure that the BuildContext '
        'is appropriate for widgets built in the dialog.')
        Widget child,
    WidgetBuilder builder,
    DialogAnimType animType = DialogAnimType.fadeIn,
    Alignment alignment = Alignment.center}) {
  assert(child == null || builder == null);
  assert(debugCheckHasMaterialLocalizations(context));

  final ThemeData theme = Theme.of(context, shadowThemeOnly: true);
  return showGeneralDialog(
    context: context,
    pageBuilder: (BuildContext buildContext, Animation<double> animation, Animation<double> secondaryAnimation) {
      final Widget pageChild = child ?? Builder(builder: builder);
      return SafeArea(
        child: Builder(builder: (BuildContext context) {
          return theme != null ? Theme(data: theme, child: pageChild) : pageChild;
        }),
      );
    },
    barrierDismissible: barrierDismissible,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: barrierColor,
    transitionDuration: const Duration(milliseconds: 250),
    transitionBuilder: (context, animation, secondaryAnimation, child) =>
        _getAnim(context, animation, secondaryAnimation, child, animType, alignment),
  );
}

Widget _getAnim(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child,
    DialogAnimType animType, Alignment alignment) {
  Widget _widget;

  switch (animType) {
    case DialogAnimType.inFromTop:
    case DialogAnimType.inFromLeft:
    case DialogAnimType.inFromRight:
    case DialogAnimType.inFromBottom:
      Offset _offset;
      if (animType == DialogAnimType.inFromTop) {
        _offset = const Offset(0.0, -1.0);
      } else if (animType == DialogAnimType.inFromLeft) {
        _offset = const Offset(-1.0, 0.0);
      } else if (animType == DialogAnimType.inFromRight) {
        _offset = const Offset(1.0, 0.0);
      } else if (animType == DialogAnimType.inFromBottom) {
        _offset = const Offset(0.0, 1.0);
      }

      _widget = SlideTransition(
        position: CurvedAnimation(
          parent: animation,
          curve: Curves.ease,
        ).drive(
          Tween<Offset>(
            begin: _offset,
            end: Offset.zero,
          ),
        ),
        child: child,
      );
      break;
    case DialogAnimType.fadeIn:
      _widget = FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: Curves.ease,
        ),
        child: child,
      );
      break;
    case DialogAnimType.scale:
      _widget = ScaleTransition(
        alignment: alignment,
        scale: CurvedAnimation(
          parent: animation,
          curve: Curves.ease,
        ),
        child: child,
      );
      break;
  }

  return _widget ??
      FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: Curves.ease,
        ),
        child: child,
      );
}
