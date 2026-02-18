import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../controller/profile_controller.dart';
import '../../model/verify_otpModel.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/AppImage.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/Strings.dart';
import '../Home/home_screen.dart';
import '../Profile/add_service.dart';
import '../Profile/add_shop.dart';
import '../Profile/create_profile.dart';
import '../onboarding/widgets/onboarding_body_widget.dart';
import '../splash/animated_image_widget.dart';
import 'LoginScreen.dart';

class VerificationSuccessPopup extends StatefulWidget {
  // VerifyData? data;
  String number;

  User? data;
  VerificationSuccessPopup({super.key, required this.data, required this.number});

  @override
  VerificationSuccessPopupState createState() => VerificationSuccessPopupState();
}

class VerificationSuccessPopupState extends State<VerificationSuccessPopup> {
  var controller=Get.put(ProfileController());
  var box=GetStorage();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Your navigation logic
      Timer(const Duration(seconds: 2), () {
        // Safely read boolean values with default fallbacks
        bool isVerified = box.read("isVerified") ?? false;
        bool isService = box.read("isService") ?? false;
        bool isShop = box.read("isShop") ?? false;
        bool isPending = box.read("isPending") ?? false;
        bool isApproved = box.read("isApproved") ?? false;
        bool isLogin = box.read("isLogin") ?? false;
        bool isDash = box.read('isDash')?? false;
        // Navigate based on the conditions
        if (isVerified) {
          Get.offAll(() => CreateProfile(mobile: box.read('phone'), isEdit: false));
        } else if (isService) {
          Get.offAll(() =>  AddServiceScreen(isEdit: false,));
        } else if (isShop) {
          Get.offAll(() => AddShopProfileScreen());
        } else if (isLogin) {
          Get.offAll(() => const LoginScreen());
        } else if (isApproved || isPending) {
          Get.offAll(() => const HomeScreen());
        }else if (isDash) {
          Get.offAll(() => const HomeScreen());
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54.withOpacity(0.4),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width/1.2,
          height: 250,
          padding:const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.all(
              Radius.circular(30.0),),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedImageWidget(
                playDuration: 600.ms,
                imageUrl: AppImages.splashIcon,),
              const SizedBox(height: 16),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle,
                    size: 25,
                    color: Colors.green,),
                  SizedBox(width: 5),
                  CustomText(
                    text: 'Verified',
                    color: Colors.green,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),

                ],
              ).animate(delay: 400.ms)
                  .shimmer(duration: 400.ms,
                  color: CupertinoColors.systemGreen)
                  .flip(),
            ],
          ),
        ),
      )
    );
  }
}
