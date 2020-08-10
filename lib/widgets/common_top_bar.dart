import 'package:bestBrain/pages/game_page/game_top_bar_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class CommonTopBar extends StatefulWidget {

  final VoidCallback onBack;

  CommonTopBar({this.onBack});

  @override
  _CommonTopBarState createState() => _CommonTopBarState();
}

class _CommonTopBarState extends State<CommonTopBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 12),
              child: GestureDetector(
                  onTap: widget.onBack,
                  child: Image.asset(R.assetsImagesStoreBack, width: 44, height: 44, fit: BoxFit.contain)),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: StoreNumWidget(),
          ),
        ],
      ),
    );
  }
}
