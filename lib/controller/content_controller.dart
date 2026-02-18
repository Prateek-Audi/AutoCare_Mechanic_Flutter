import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../model/ContentModel.dart';
import '../service/api/httpServices.dart';
import '../widgets/utils.dart';

class ContentController extends GetxController {
  var isLoading = true.obs,isSubmitting=false.obs,isEmpty=false.obs;
  final HttpServices httpServices = HttpServices();
  String tag;
  var data=Data().obs;


  ContentController(this.tag);

  @override
  void onInit() {
    super.onInit();
    getData(tag);
  }

  void getData(String tag) async {
    var res = await httpServices.queryApi(tag);
    if (res!=null && res.success == true) {
      data.value=res.data!;

      isLoading.value=false;
    } else {
      isLoading.value=false;
    }
    update();
  }

  void submitRequest(String desc) async {
    isSubmitting(true);
    try{
      var res = await httpServices.contactUsApi(desc);
      if (res!=null && res.success == true) {
        Utils.showToast('Your request has been submitted!');
        Get.back();
        isSubmitting.value=false;
      } else {
        isSubmitting.value=false;
      }
      update();
    }catch(e){
      debugPrint("Error:  $e");
      isSubmitting(false);
    }finally{
      isSubmitting(false);

    }
  }
}