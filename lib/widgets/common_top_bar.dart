import 'package:bestBrain/pages/game_page/game_top_bar_widget.dart';
import 'package:bestBrain/pages/home_page/child/home_top.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class CommonTopBar extends StatelessWidget {
  final VoidCallback onBack;

  final bool enableClick;

  CommonTopBar({this.onBack, this.enableClick = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      child: Stack(
        children: [
          Align(
            alignment: Alignment(-1.0, -0.1),
            child: Padding(
              padding: EdgeInsets.only(left: 12),
              child: GestureDetector(
                  onTap: onBack,
                  child: Image.asset(R.assetsImagesStoreBack, width: 44, height: 44, fit: BoxFit.contain)),
            ),
          ),
          Positioned(
            top: 0,
            bottom: 0,
            right: 9.5,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Light(enableClick: enableClick),
                SizedBox(width: 7.5),
                Coin(enableClick: enableClick),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
