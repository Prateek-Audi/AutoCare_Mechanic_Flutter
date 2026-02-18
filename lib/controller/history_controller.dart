//
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../model/history_model.dart';
import '../service/api/httpServices.dart';
//
// class HistoryController extends GetxController {
//   var historyData = <HistoryData>[].obs;
//   final HttpServices httpServices = HttpServices();
//   var isLoading = true.obs;
//   var tab='confirmed';
//
//   HistoryController(this.tab);
//
//   @override
//   void onInit() {
//     super.onInit();
//     fetchBookingData(tab);
//   }
//
//   // Mock fetch function (replace with actual API call)
//   void fetchBookingData(tab) async {
//     try {
//       var res = await httpServices.historyApi(tab);
//
//       isLoading(true);
//       if (res != null && res.success == true) {
//         historyData.clear();
//         historyData.value = res.data;
//         isLoading(false);
//       } else {
//         historyData.clear();
//         isLoading(false);
//       }
//     }catch(e){
//       debugPrint("exception--$e");
//     } finally {
//       isLoading(false);
//     }
//   }
// }
class HistoryController extends GetxController {
  var historyData = <HistoryData>[].obs;
  final HttpServices httpServices = HttpServices();

  var isLoading = true.obs;
  var isMoreLoading = false.obs;
  var hasMoreData = true.obs;

  int currentPage = 1;
  final int pageSize = 10;
  var tab = 'confirmed';

  HistoryController(this.tab);

  @override
  void onInit() {
    super.onInit();
    fetchBookingData(tab, isFirstLoad: true);
  }

  void fetchBookingData(String tab, {bool isFirstLoad = false}) async {
    if (isFirstLoad) {
      currentPage = 1;
      hasMoreData.value = true;
      isLoading(true);
    } else {
      if (!hasMoreData.value) return;
      isMoreLoading(true);
    }

    try {
      var res = await httpServices.historyApi(tab, page: currentPage, limit: pageSize);

      if (res != null && res.success == true && res.data.isNotEmpty) {
        if (isFirstLoad) {
          historyData.value = res.data;
        } else {
          historyData.addAll(res.data);
        }

        if (res.data.length < pageSize) {
          hasMoreData.value = false;
        } else {
          currentPage++;
        }
      } else {
        if (isFirstLoad) historyData.clear();
        hasMoreData.value = false;
      }
    } catch (e) {
      debugPrint("Error while loading bookings: $e");
    } finally {
      isLoading(false);
      isMoreLoading(false);
    }
  }
}
