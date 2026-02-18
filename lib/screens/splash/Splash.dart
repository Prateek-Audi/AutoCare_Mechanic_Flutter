import 'package:mechanic/screens/Home/home_screen.dart';
import 'package:mechanic/screens/Login/LoginScreen.dart';
import 'package:mechanic/screens/Profile/add_shop.dart';
import 'package:mechanic/screens/Profile/create_profile.dart';
import 'package:mechanic/widgets/CustomText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'dart:async';
import '../../controller/profile_controller.dart';
import '../../widgets/AppImage.dart';
import '../../widgets/Strings.dart';
import '../Profile/add_service.dart';
import '../Profile/add_serviceScreen.dart';
import '../onboarding/widgets/onboarding_body_widget.dart';
import 'animated_image_widget.dart';
import 'package:mechanic/screens/Notification/notification_module.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final box = GetStorage();

  @override
  void initState() {
    super.initState();
    startTimer();

  }

  void startTimer() {
    Timer(const Duration(seconds: 2), () => navigate());
  }


  void navigate() async {

    String? token=await NotificationModule.getFCMToken();
    print("object--$token");
    if (box.read('token') != null && box.read('token').isNotEmpty) {
      Get.put(ProfileController());

      Timer(const Duration(seconds: 2), () {
        // Safely read boolean values with default fallbacks
        bool isVerified = box.read("isVerified") ?? false;
        bool isService = box.read("isService") ?? false;
        bool isShop = box.read("isShop") ?? false;
        bool isPending = box.read("isPending") ?? false;
        bool isApproved = box.read("isApproved") ?? false;
        bool isLogin = box.read("isLogin") ?? false;

        print("boolean----$isVerified   $isService   $isLogin  $isShop  $isApproved");

        // Navigate based on the conditions
        if (isVerified) {
          Get.off(() => CreateProfile(mobile: box.read('phone'), isEdit: false));
        } else if (isService) {
          Get.off(() =>  AddServiceScreen(isEdit: false,));
        } else if (isShop) {
          Get.off(() => AddShopProfileScreen());
        } else if (isLogin) {
          Get.off(() => const LoginScreen());
        } else if (isApproved || isPending) {
          Get.off(() => const HomeScreen());
        } else {
          Get.off(() => const OnBoardingBodyWidget());
        }
      });
    } else {
      Get.to(() => const OnBoardingBodyWidget());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0,vertical: 20),
          child: CustomText(text: "${Strings.appName.split(" ")[0]} ${Strings.appName.split(" ")[1]}${Strings.appName.split(" ")[2]}",
            fontSize: 28,
            color: Theme.of(context).primaryColor,
            align: TextAlign.center,
            fontFamily: "audioWide",
            maxLine: 4,
          ),
        ),
        body: Container(
          alignment: Alignment.center,
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          padding: const EdgeInsets.only(top: 150),
          child: AnimatedImageWidget(
              playDuration: 600.ms,
            imageUrl: AppImages.splashIcon,),
        ),
      ),
    );
  }
}

