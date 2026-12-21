import 'package:get/get.dart';

import '../../presentation/controller/reviews_controller.dart';

initReviews() {
  if (!Get.isRegistered<ReviewsController>()) {
    Get.put<ReviewsController>(ReviewsController());
  }
}

disposeReviews() {
  if (Get.isRegistered<ReviewsController>()) {
    Get.delete<ReviewsController>();
  }
}
