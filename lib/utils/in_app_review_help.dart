import 'package:in_app_review/in_app_review.dart';

class InAppReviewHelp {
  static final InAppReview _inAppReview = InAppReview.instance;

  static void requestReview() async {
    bool isAvailable = await _inAppReview.isAvailable();
    if (isAvailable) {
      _inAppReview.requestReview();
    }
  }
}
