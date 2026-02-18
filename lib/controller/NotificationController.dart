import 'package:get/get.dart';

import '../model/NotificationModel.dart';
import '../service/api/httpServices.dart';

class NotificationController extends GetxController {
  // final Rx<NotificationModel?> _notificationModel = Rx(null);
  final HttpServices httpServices = HttpServices();
  var isLoading=true.obs;
  var notificationModel=<NotificationData>[].obs;


  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    var res = await httpServices.fetchNotifications();
    if (res!=null && res.success == true) {
      isLoading.value=false;
      notificationModel.value=res.data!;
    } else {
      isLoading.value=false;
    }
    update();
  }
}