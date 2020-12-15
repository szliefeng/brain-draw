import 'package:flutter_inapp_review/flutter_inapp_review.dart';

class InAppReviewHelp {
  static Future<void> requestReview() async {
    bool isAvailable = await FlutterInappReview.isAvailable();
    if (isAvailable) {
      FlutterInappReview.requestReview();
    }
  }
}
