import 'package:bestBrain/model/provider/internal_ad_model.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/hex_color.dart';
import 'package:provider/provider.dart';

class InternalAdCountdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<InternalAdModel, bool>(
      builder: (_, showTime, child) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: showTime ? _Countdown() : SizedBox.shrink(),
      ),
      selector: (_, model) => model.time != null && model.time > 0,
    );
  }
}

class _Countdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<InternalAdModel, int>(
        builder: (_, time, child) => Container(
          constraints: BoxConstraints(minWidth: 50, minHeight: 25),
          decoration: BoxDecoration(
            border: Border.all(color: HexColor('#262626'), width: 2),
            borderRadius: BorderRadius.circular(99)
          ),
          alignment: Alignment.center,
          child: Text(
            '$time\s',
            style: TextStyle(fontSize: 18, fontFamily: 'baloob'),
          ),
        ),
        selector: (_, model) => model.time,
      ),
    );
  }
}
