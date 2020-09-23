import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/common_top_bar.dart';
import 'package:flutter/material.dart';

class BrushListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        resizeToAvoidBottomPadding: false,
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                R.assetsImagesSignInBg,
                fit: BoxFit.cover,
              ),
              Align(
                alignment: Alignment.topCenter,
                child: CommonTopBar(
                  onBack: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BrushPageView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
