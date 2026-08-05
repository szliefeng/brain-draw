import 'package:flutter/material.dart';

class TipAnim extends StatefulWidget {
  final Widget child;
  final Alignment alignment;
  final ValueChanged<AnimationController> onUpdateController;
  final VoidCallback onDismiss;

  TipAnim({
    required this.child,
    required this.alignment,
    required this.onUpdateController,
    required this.onDismiss,
  });

  @override
  _TipAnimState createState() => _TipAnimState();
}

class _TipAnimState extends State<TipAnim> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   CurvedAnimation _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));

    _animation = CurvedAnimation(parent: _controller, curve: const ElasticOutCurve(1.2), reverseCurve: Curves.easeInCubic);

    _controller.forward();

    widget.onUpdateController(_controller);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) {
        widget.onDismiss();
      }
    });
  }

  @override
  void dispose() {
    widget.onUpdateController(null!);
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) => Transform.scale(
        scale: _animation.value,
        alignment: widget.alignment,
        child: child,
      ),
      child: widget.child,
    );
  }
}
