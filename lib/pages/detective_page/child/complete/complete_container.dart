import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'complete_failure.dart';
import 'complete_success.dart';

class CompleteContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<DetectiveModel, CompleteStatus>(
      builder: (_, status, child) {
        switch (status) {
          case CompleteStatus.SUCCESS:
            return CompleteSuccess();
          case CompleteStatus.FAILURE:
            return CompleteFailure();
          case CompleteStatus.NONE:
          default:
            return SizedBox.shrink();
        }
      },
      selector: (_, model) => model.completeStatus,
    );
  }
}
