import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgPeopleImage extends StatelessWidget {
  final Future<String> svg;
  final double? width;
  final Alignment? alignment;
  final BoxFit? fit;

  SvgPeopleImage(this.svg, {this.width, this.alignment, this.fit});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: svg,
      builder: (_, snapshot) {
        if (snapshot.hasData) {
          return SvgPicture.string(
            snapshot.data!,
            width: width,
            alignment: alignment!,
            fit: fit!,
          );
        }

        return Container();
      },
    );
  }
}
