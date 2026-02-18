import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/AppColors.dart';
import '../widgets/AppImage.dart';
import 'CustomText.dart';
import 'package:toastification/toastification.dart';

class Utils {
  static void showSnackBar(String title, String message) {
    Get.snackbar(title, message,
        colorText: AppColors.whiteColor,
        backgroundColor: AppColors.primary,
        icon: Image.asset(
          AppImages.splashIcon,
          width: 100,
          height: 100,
          color: AppColors.whiteColor,
          fit: BoxFit.contain,
        )
    );
  }
  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showDefaultSnackBar(String title,String message,BuildContext context){
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: CupertinoColors.white,
        content: ListTile(
      title: CustomText(text: title,),
      subtitle: CustomText(text: message,),
    )));

  }

  static showToast(String message){
    return toastification.show(
      autoCloseDuration: Duration(milliseconds: 2000),
      title: CustomText(text: message),
    );
  }
}
