import 'package:bestBrain/model/provider/internal_ad_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class InternalAdClose extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<InternalAdModel, bool>(
      builder: (_, showClose, child) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: showClose ? _Close() : SizedBox.shrink(),
      ),
      selector: (_, model) => model.showClose,
    );
  }
}

class _Close extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () => Provider.of<InternalAdModel>(context, listen: false).logic.onClose(),
        child: Padding(
          padding: EdgeInsets.all(30),
          child: Image.asset(
            R.assetsImagesIcClose,
            width: 17,
          ),
        ),
      ),
    );
  }
}
