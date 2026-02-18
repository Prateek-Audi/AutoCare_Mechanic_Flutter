// Controller to fetch and handle home data
import 'dart:convert';

import 'package:get/get.dart';
import 'package:mechanic/model/history_model.dart';
import 'package:mechanic/widgets/utils.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../model/home_model.dart'; // Replace with your actual model import
import '../service/api/httpServices.dart';

class HomeController extends GetxController {
  var homeData = HomeData().obs; // Replace HomeData with your actual data type
  final HttpServices httpServices = HttpServices();
  var isLoading = true.obs,isAccepting=false.obs,isDecline=false.obs,viewBooking=false.obs,isUpdating=false.obs,isGenerating=false.obs;
  var section = 'default';
  RxInt clickedIndex = (-1).obs;
  RxString loadingType = ''.obs; // values: '', 'accept', 'decline'
  var refreshController =RefreshController();

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  void fetchHomeData() async {
    isLoading(true);
    try {
      var res = await httpServices.homeApi(); // Replace with actual API call
      if (res != null && res.success == true) {
        homeData.value = res.data!;
        refreshController.refreshCompleted();
      } else {
        refreshController.refreshFailed();

      }
    } catch (e) {
      // Optionally log or handle error
      refreshController.refreshFailed();
    } finally {
      isLoading(false);
      refreshController.refreshFailed();
    }
  }

  void updateData(String? id, List<VehicleService> vehicleService, String? bookingType) async {

    isUpdating(true);
    // try {
    List<Map<String, dynamic>> transformedList = vehicleService.map((service) => service.toShortJson()).toList();

    // List<Map<String, dynamic>> jsonList = vehicleService.map((e) => e.toJson()).toList();
      print(transformedList);

      var res = await httpServices.updateCharges(id.toString(),transformedList,bookingType.toString()); // Replace with actual API call
      if (res != null && res.success == true) {

        Utils.showToast(res.message.toString());
      } else {
        Utils.showToast("${res?.message}".toString());
      }
      isUpdating(false);

    // } catch (e) {
      // Optionally log or handle error
    // } finally {
    //   isLoading(false);
    // }
  }

  Future<void> confirmRequest(String? id, String? bookingType,request) async {

    if(request=='accept') {
      isAccepting(true);
    }else{
      isDecline(true);
    }
    // try {

    var res = await httpServices.updateRequest(id.toString(),bookingType.toString(),request); // Replace with actual API call
    if (res != null && res.success == true) {
      Utils.showToast(res.message.toString());
    } else {
      Utils.showToast("${res?.message}".toString());
    }
    if(request=='accept') {
      isAccepting(false);
    }else{
      isDecline(false);
    }
    // } catch (e) {
    // Optionally log or handle error
    // } finally {
    //   isLoading(false);
    // }
  }


}
