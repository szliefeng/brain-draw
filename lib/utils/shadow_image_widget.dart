import 'package:flutter/material.dart';

class ShadowImage extends StatelessWidget {
  final String? image;

  const ShadowImage({Key? key, this.image}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(image!)),
        boxShadow: [BoxShadow(color: Color(0x4D515D74), offset: Offset(0.0, 10), blurRadius: 15, spreadRadius: 1)]
      ),
    );
  }
}
