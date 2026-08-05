import 'package:flutter/material.dart';

class PressAnimationImage extends StatefulWidget {
  final String? firstImage;
  final String? secondImage;

  final double? width;
  final double? height;

  final VoidCallback? onClick;

  PressAnimationImage({this.firstImage, this.secondImage, this.width, this.height, this.onClick})
      : assert(firstImage != null && secondImage != null),
        assert(width != null && height != null);

  @override
  _PressAnimationImageState createState() => _PressAnimationImageState();
}

class _PressAnimationImageState extends State<PressAnimationImage> {
late   String _image;

  @override
  void initState() {
    super.initState();
    _image = widget.firstImage!;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTapDown: (details) {
          setState(() {
            _image = widget.secondImage!;
          });
        },
        onTapUp: (details) {
          setState(() {
            _image = widget.firstImage!;
            if (widget.onClick != null) {
              widget.onClick!();
            }
          });
        },
        child: Image.asset(
          _image,
          width: widget.width,
          height: widget.height,
          fit: BoxFit.contain,
        ));
  }
}
