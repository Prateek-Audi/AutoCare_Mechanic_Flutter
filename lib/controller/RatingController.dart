
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../model/RatingModel.dart';
import '../service/api/httpServices.dart';
import '../widgets/utils.dart';

class RatingController extends GetxController {
  var reviewList = <RatingData>[].obs;
  final formattedDate = RxString('');
  var isLoading = true.obs,isEmpty=false.obs,isEnable=false.obs;
  final HttpServices httpServices = HttpServices();
  var ratingId;

  RatingController(this.ratingId);

  @override
  void onInit() {
    super.onInit();
    getRatings(ratingId);
  }

  void getRatings(ratingId) async {
    var res = await httpServices.getAllRating(ratingId);
    if (res!=null && res.success == true) {

      isLoading.value=false;
      reviewList.value=res.data;
    } else {
      isLoading.value=false;
    }
    update();
  }

  void createRating(ratingId,star,comment,orderId) async {
    var res = await httpServices.createReview(ratingId,star,comment,orderId);
    if (res!=null && res.success == true) {

      getRatings(ratingId);
      isEnable.value=false;
      Get.back();
      Utils.showToast("${res.message}");
    } else {
      isEnable.value=false;
      Utils.showToast("${res?.message}");
    }
    update();
  }
  void formatDate(DateTime? createdAt) {
    if (createdAt != null) {
      formattedDate.value = DateFormat('MMMM d, yyyy').format(createdAt);
    }
  }
}