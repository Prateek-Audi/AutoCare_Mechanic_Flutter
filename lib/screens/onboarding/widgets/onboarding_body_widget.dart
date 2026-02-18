import 'package:mechanic/screens/Login/LoginScreen.dart';
import 'package:mechanic/widgets/CustomText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import '../../../widgets/AppColors.dart';
import '../../../widgets/AppImage.dart';
import '../../../widgets/Strings.dart';
import 'animated_button_widget.dart';
import 'animated_description_widget.dart';
import 'animated_dish_widget.dart';
import 'animated_title_widget.dart';

class OnBoardingBodyWidget extends StatefulWidget {
  const OnBoardingBodyWidget({super.key});

  @override
  State<OnBoardingBodyWidget> createState() => _OnBoardingBodyWidgetState();
}

class _OnBoardingBodyWidgetState extends State<OnBoardingBodyWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late bool isFirst=true;

  @override
  void initState() {
    _controller = AnimationController(vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mainPlayDuration = 1000.ms;
    final leavesDelayDuration = 600.ms;
    final titleDelayDuration = mainPlayDuration + 50.ms;
    final descriptionDelayDuration = titleDelayDuration + 300.ms;
    final buttonDelayDuration = descriptionDelayDuration + 100.ms;
    final buttonPlayDuration = mainPlayDuration - 200.ms;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: AnimatedCrossFade(
          firstChild: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                 Flexible(
                  flex: 3,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height/2,
                  ),
                ),
                Flexible(
                  flex: 5,
                  child: AnimatedOnBoardWidget(
                    dishPlayDuration: mainPlayDuration,
                    leavesDelayDuration: leavesDelayDuration,
                    imagePath: AppImages.onBoard,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Flexible(
                  flex: 6,
                  child: AnimatedDescriptionWidget(
                    descriptionPlayDuration: mainPlayDuration,
                    descriptionDelayDuration: descriptionDelayDuration,
                    title:Strings.getStart,
                  ),
                ),
                Flexible(
                  flex: 2,
                  child: AnimatedTitleWidget(
                    titleDelayDuration: mainPlayDuration,
                    mainPlayDuration: descriptionDelayDuration,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: GestureDetector(
                    onTap: () {
                      // _controller.forward();
                      // _controller.addStatusListener((status) {
                      //   if (status == AnimationStatus.completed) {
                      //
                      //     Future.delayed(400.ms, () {
                      //       // Navigator.of(context).pushNamed('home');
                      //       // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const SelectProfilePage()));
                      //     });
                      //   }
                      // });
                      setState(() {
                        isFirst=!isFirst;
                      });
                    },
                    child: AnimatedButtonWidget(
                        buttonDelayDuration: buttonDelayDuration,
                        buttonPlayDuration: buttonPlayDuration,
                      title: Strings.onBoardingButton,),
                  ),
                )
              ],
            )
                .animate(
                  autoPlay: false,
                  controller: _controller,
                )
                .blurXY(begin: 0, end: 50, duration: 600.ms, curve: Curves.easeInOut)
                .scaleXY(begin: 1, end: 0.6)
                .fadeOut(
                  begin: 1,
                ),
          ),
          secondChild:SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                Flexible(
                  flex: 6,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height/2,
                  ),
                ),
                Flexible(
                  flex: 2,
                  child: AnimatedOnBoardWidget(
                    dishPlayDuration: mainPlayDuration,
                    leavesDelayDuration: leavesDelayDuration,
                    imagePath: AppImages.splashIcon,
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                Flexible(
                  flex: 2,
                  child: AnimatedDescriptionWidget(
                    descriptionPlayDuration: mainPlayDuration,
                    descriptionDelayDuration: descriptionDelayDuration,
                    title:Strings.welcomeMsg,
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                Expanded(
                  flex: 2,
                  child: GestureDetector(
                    onTap: () {
                      _controller.forward();
                      _controller.addStatusListener((status) {
                        if (status == AnimationStatus.completed) {
                          Future.delayed(400.ms, () {
                            Get.to(()=>const LoginScreen());
                            // Navigator.of(context).pushNamed('home');
                            // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const SelectProfilePage()));
                          });
                        }
                      });
                    },
                    child: AnimatedButtonWidget(
                      buttonDelayDuration: buttonDelayDuration,
                      buttonPlayDuration: buttonPlayDuration,
                      title: Strings.signUp,),
                  ),
                ),
                // const Padding(
                //   padding: EdgeInsets.symmetric(vertical: 20),
                //   child: CustomText(text:
                //   "OR",
                //     align: TextAlign.center,
                //     fontWeight: FontWeight.w500,
                //     fontSize: 16,
                //     // fontFamily: "Righteous",
                //     color: AppColors.primary,
                //   ),
                // ),
                // Expanded(
                //   flex: 2,
                //   child: GestureDetector(
                //     onTap: () {
                //       _controller.forward();
                //       _controller.addStatusListener((status) {
                //         if (status == AnimationStatus.completed) {
                //           Future.delayed(400.ms, () {
                //             // Navigator.of(context).pushNamed('home');
                //             // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const SelectProfilePage()));
                //           });
                //         }
                //       });
                //     },
                //     child: AnimatedButtonWidget(
                //       buttonDelayDuration: buttonDelayDuration,
                //       buttonPlayDuration: buttonPlayDuration,
                //       title: Strings.onBoardingButton,),
                //   ),
                // )
              ],
            )
                .animate(
              autoPlay: false,
              controller: _controller,
            )
                .blurXY(begin: 0, end: 50, duration: 600.ms, curve: Curves.easeInOut)
                .scaleXY(begin: 1, end: 0.6)
                .fadeOut(
              begin: 1,
            ),
          ), crossFadeState: isFirst?CrossFadeState.showFirst:CrossFadeState.showSecond,
          duration: const Duration(milliseconds: 1000),
        ),
      ),
    );
  }
}
