
import 'dart:typed_data';

import 'package:bestBrain/model/provider/game_model/game_test_mode_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestDetect extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        child: Stack(
          children: <Widget>[
            IgnorePointer(
              child: Container(
                color: Colors.white.withOpacity(0.6),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Selector<GameTestModeModel, Uint8List>(
                      builder: (_, bytes, child) => bytes != null ? Image.memory(bytes) : Container(),
                      selector: (_, model) => model.detectImage,
                    ),
                    SizedBox(height: 10.w),
                    Selector<GameTestModeModel, Tuple2>(
                      builder: (_, tuple, child) => Text('answer: ${tuple.item1}'),
                      selector: (_, model) => Tuple2(model.answer, model.answer?.length),
                    ),
                    Selector<GameTestModeModel, Tuple2>(
                      builder: (_, tuple2, child) => ListView.separated(
                        itemBuilder: (_, index) => Row(
                          children: <Widget>[
                            Text(' ${index + 1} - '),
                            Expanded(child: Text('${tuple2.item1[index]['label']}')),
                            Expanded(child: Text('${tuple2.item1[index]['confidence']}')),
                          ],
                        ),
                        separatorBuilder: (_, index) => Divider(),
                        itemCount: tuple2.item1?.length ?? 0,
                        shrinkWrap: true,
                      ),
                      selector: (_, model) => Tuple2(model.resultList, model.resultList?.length),
                    ),
                    Selector<GameTestModeModel, bool>(
                      builder: (_, isContains, child) => isContains != null
                          ? Text(
                        'isContains: $isContains',
                        style: TextStyle(color: isContains ? Colors.green : Colors.red),
                      )
                          : Container(),
                      selector: (_, model) => model.isContains,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}