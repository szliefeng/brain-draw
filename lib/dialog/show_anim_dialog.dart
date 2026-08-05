import 'package:flutter/material.dart';

enum DialogAnimType {
  inFromTop,
  inFromLeft,
  inFromRight,
  inFromBottom,
  fadeIn,
  scale,
  scaleReverseFade,
}

Future<T?> showAnimDialog<T>({
  required
      BuildContext context,
  required
      String routeName,
  bool barrierDismissible = false,
  Color barrierColor = Colors.black54,
  @Deprecated('Instead of using the "child" argument, return the child from a closure '
      'provided to the "builder" argument. This will ensure that the BuildContext '
      'is appropriate for widgets built in the dialog.')
      Widget? child,
  WidgetBuilder? builder,
  DialogAnimType animType = DialogAnimType.fadeIn,
  Curve curve = Curves.ease,
  Curve reverseCurve = Curves.ease,
  Duration transitionDuration = const Duration(milliseconds: 250),
  Duration? reverseTransitionDuration,
  bool safe = true,
  Alignment alignment = Alignment.center,
}) {
  assert(child == null || builder == null);
  assert(debugCheckHasMaterialLocalizations(context));

  assert(routeName != null, '没有设置路由名称');

  final ThemeData theme = Theme.of(context);

  return _showGeneralDialog(
    context: context,
    pageBuilder: (BuildContext buildContext, Animation<double> animation, Animation<double> secondaryAnimation) {
      final Widget pageChild = child ?? Builder(builder: builder!);

      Widget widget = Builder(builder: (BuildContext context) {
        return theme != null ? Theme(data: theme, child: pageChild) : pageChild;
      });

      if (safe) return SafeArea(child: widget);

      return widget;
    },
    barrierDismissible: barrierDismissible,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: barrierColor,
    transitionDuration: transitionDuration,
    reverseTransitionDuration: reverseTransitionDuration ?? transitionDuration,
    transitionBuilder: (context, animation, secondaryAnimation, child) => _getAnim(context, animation, secondaryAnimation, child, animType, curve, reverseCurve, alignment),
    settings: RouteSettings(name: routeName),
  );
}

Widget _getAnim(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child, DialogAnimType animType, Curve curve, Curve reverseCurve, Alignment alignment) {
  Widget _widget;

  switch (animType) {
    case DialogAnimType.inFromTop:
    case DialogAnimType.inFromLeft:
    case DialogAnimType.inFromRight:
    case DialogAnimType.inFromBottom:
      Offset _offset = Offset.zero;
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
          curve: curve,
          reverseCurve: reverseCurve,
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
          curve: curve,
          reverseCurve: reverseCurve,
        ),
        child: child,
      );
      break;
    case DialogAnimType.scale:
      _widget = ScaleTransition(
        alignment: alignment,
        scale: CurvedAnimation(
          parent: animation,
          curve: curve,
          reverseCurve: reverseCurve,
        ),
        child: child,
      );
      break;
    case DialogAnimType.scaleReverseFade:
      if (animation.status == AnimationStatus.reverse) {
        _widget = FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: curve,
            reverseCurve: reverseCurve,
          ),
          child: ScaleTransition(
            alignment: alignment,
            scale: CurvedAnimation(
              parent: animation,
              curve: curve,
              reverseCurve: reverseCurve,
            ).drive(Tween<double>(begin: 1.2, end: 1.0)),
            child: child,
          ),
        );
      } else {
        _widget = ScaleTransition(
          alignment: alignment,
          scale: CurvedAnimation(
            parent: animation,
            curve: curve,
            reverseCurve: reverseCurve,
          ),
          child: child,
        );
      }
      break;
  }

  return _widget ??
      FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: curve,
          reverseCurve: reverseCurve,
        ),
        child: child,
      );
}

Future<T?> _showGeneralDialog<T>({
  required BuildContext context,
  required RoutePageBuilder pageBuilder,
  bool? barrierDismissible,
  String? barrierLabel,
  Color? barrierColor,
  Duration? transitionDuration,
  Duration? reverseTransitionDuration,
  RouteTransitionsBuilder? transitionBuilder,
  RouteSettings? settings,
}) {
  assert(pageBuilder != null);
  assert(!barrierDismissible! || barrierLabel != null);
  return Navigator.of(context, rootNavigator: true).push<T>(_DialogRoute<T>(
      pageBuilder: pageBuilder,
      barrierDismissible: barrierDismissible!,
      barrierLabel: barrierLabel,
      barrierColor: barrierColor!,
      transitionDuration: transitionDuration!,
      reverseTransitionDuration: reverseTransitionDuration!,
      transitionBuilder: transitionBuilder,
      settings: settings));
}

class _DialogRoute<T> extends PopupRoute<T> {
  _DialogRoute({
    required RoutePageBuilder pageBuilder,
    bool barrierDismissible = true,
    String? barrierLabel,
    Color barrierColor = const Color(0x80000000),
    Duration transitionDuration = const Duration(milliseconds: 200),
    Duration reverseTransitionDuration = const Duration(milliseconds: 200),
    RouteTransitionsBuilder? transitionBuilder,
    RouteSettings? settings,
  })  : assert(barrierDismissible != null),
        _pageBuilder = pageBuilder,
        _barrierDismissible = barrierDismissible,
        _barrierLabel = barrierLabel,
        _barrierColor = barrierColor,
        _transitionDuration = transitionDuration,
        _reverseTransitionDuration = reverseTransitionDuration,
        _transitionBuilder = transitionBuilder,
        super(settings: settings);

  final RoutePageBuilder _pageBuilder;

  @override
  bool get barrierDismissible => _barrierDismissible;
  final bool _barrierDismissible;

  @override
  String? get barrierLabel => _barrierLabel;
  final String? _barrierLabel;

  @override
  Color get barrierColor => _barrierColor;
  final Color _barrierColor;

  @override
  Duration get transitionDuration => _transitionDuration;

  @override
  Duration get reverseTransitionDuration => _reverseTransitionDuration;

  final Duration _transitionDuration;

  final Duration _reverseTransitionDuration;

  final RouteTransitionsBuilder? _transitionBuilder;

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
    return Semantics(
      child: _pageBuilder(context, animation, secondaryAnimation),
      scopesRoute: true,
      explicitChildNodes: true,
    );
  }

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
    if (_transitionBuilder == null) {
      return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.linear,
          ),
          child: child);
    } // Some default transition
    return _transitionBuilder(context, animation, secondaryAnimation, child);
  }
}
