import 'package:get_storage/get_storage.dart';
import 'package:mechanic/controller/profile_controller.dart';
import 'package:mechanic/screens/drawer/drawer_screen.dart';
import 'package:mechanic/screens/vehicle_service/vehicle_serviceScreen.dart';
import 'package:mechanic/widgets/CustomButton.dart';
import 'package:mechanic/widgets/CustomText.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../controller/home_controller.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/bannerView.dart';
import '../../widgets/custom_appBar.dart';
import '../Content/ContentScreen.dart';
import '../order_history/booking_history.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var controller=Get.put(HomeController());
  var profileController=Get.put(ProfileController());

  var box=GetStorage();
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> key = GlobalKey(); // Create a key
  List palette= <Color>[
    const Color(0xFFAFA4E3),
    const Color(0xFFA2EBE6),
    const Color(0xFFF17D7D),
  ];
  List nameList= <String>[
    "Active",
    "Pending",
    "Cancelled",
  ];



  @override
  void initState() {
    play();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Obx(()=> Skeletonizer(
      enabled: controller.isLoading.value,
      child: profileController.isPending.value?
        Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                const CustomText(text: "Your Shop has been send for approval.",fontWeight: FontWeight.bold,fontSize: 28,maxLine: 2,align: TextAlign.center,),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50.0),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset("assets/images/backdrop.png",height: 180,),
                      const Padding(
                        padding: EdgeInsets.only(top: 5.0),
                        child: Icon(CupertinoIcons.stopwatch_fill,color: AppColors.primary,size: 55,),
                      ),
                    ],
                  ),
                ),
                const CustomText(text: "We will notify you once  your services are approved",fontWeight: FontWeight.bold,fontSize: 22,maxLine: 2,align: TextAlign.center,),
              ],
            ),
          ),
        ):(profileController.isApproved.value && profileController.isDash.isFalse)?
        Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                const CustomText(text: "Congratulations!",fontWeight: FontWeight.bold,fontSize: 28,maxLine: 2,align: TextAlign.center,),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50.0),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset("assets/images/backdrop.png",height: 180,),
                      Padding(
                        padding: const EdgeInsets.only(left: 30.0,bottom: 20),
                        child: Image.asset('assets/images/thank_you.png',height: 100,),
                      ),
                    ],
                  ),
                ),
                const CustomText(text: "Your  services have \nbeen approved",fontWeight: FontWeight.bold,fontSize: 22,maxLine: 2,align: TextAlign.center,),
                const SizedBox(height: 10,),
                CustomButton(cornerRadius: 10,title: 'Proceed to dashboard',
                  textStyle: const TextStyle(fontSize: 14),
                  backgroundColor: AppColors.primary,onPressed: (){
                  box.write('isDash', true);
                  profileController.isDash.value=box.read('isDash');
                  },width: MediaQuery.sizeOf(context).width,)
      
              ],
            ),
          ),
        ):
        profileController.isDash.isTrue?Scaffold(
          key: key,
          appBar: PreferredSize(preferredSize: Size(MediaQuery.of(context).size.width, 80), child:  CustomAppBar(globalKey: key,)),
          drawer: const CustomDrawer(),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index; // Update the current index
              });
              if(index==0){
                // Get.to(()=>RatingScreen('', ''));
              }else if(index==1){
                Get.to(()=>VehicleServiceScreen(data:profileController.profileData.value.vendorServices));
              }else if(index==2){
                Get.to(()=>ContentScreen(tag: 'help_center',));
              }
              setState(() {
                _currentIndex = 0;
                controller.viewBooking.value=!controller.viewBooking.value;
              });
            },
            type: BottomNavigationBarType.fixed, // Ensures all items are visible
            selectedItemColor: AppColors.primary,
            unselectedItemColor: Colors.grey,
            items:  [
              BottomNavigationBarItem(
                icon: Image.asset('assets/icons/home.png',height: 20,
                  color: _currentIndex==0?AppColors.primary:Colors.grey,
                ),
                label: 'Home',
              ),
              // BottomNavigationBarItem(
              //   icon: Image.asset('assets/icons/kid_star.png',height: 20,
              //     color: _currentIndex==1?AppColors.primary:Colors.grey,
              //   ),
              //   label: 'My Rating',
              // ),
              BottomNavigationBarItem(
                icon: Image.asset('assets/icons/service.png',height: 20,
                  color: _currentIndex==2?AppColors.primary:Colors.grey,
                ),
                label: 'My Service',
              ),
              BottomNavigationBarItem(
                icon: Image.asset('assets/icons/help.png',height: 20,
                  color: _currentIndex==3?AppColors.primary:Colors.grey,
                ),
                label: 'Help Center',
              ),
            ],
          ),
          body: Obx(()=>AnimatedCrossFade(
            firstChild: SizedBox(
              height: MediaQuery.of(context).size.height, // Set a definite size
              child: firstChild(),
            ),
            secondChild: SizedBox(
              height: MediaQuery.of(context).size.height, // Set a definite size
              child: secondChild(),
            ),
            crossFadeState: controller.viewBooking.value ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
          ),

        ):Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                const CustomText(text: "Your Shop has been send for approval.",fontWeight: FontWeight.bold,fontSize: 28,maxLine: 2,align: TextAlign.center,),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50.0),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset("assets/images/backdrop.png",height: 180,),
                      const Padding(
                        padding: EdgeInsets.only(top: 5.0),
                        child: Icon(CupertinoIcons.stopwatch_fill,color: AppColors.primary,size: 55,),
                      ),
                    ],
                  ),
                ),
                const CustomText(text: "We will notify you once  your services are approved",fontWeight: FontWeight.bold,fontSize: 22,maxLine: 2,align: TextAlign.center,),
              ],
            ),
          ),
        ),
    ),
    );
  }

  firstChild() {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final allBookings = controller.homeData.value.allBooking ?? [];
    final bookingMap = {
      for (var booking in allBookings) booking.id ?? '': booking.count ?? 0,
    };

    final bookingKeys = ['active', 'pending', 'cancelled'];
    final nameList = ['Bookings Active', 'Bookings Pending', 'Bookings Cancelled'];
    final palette = [Color(0xFFAFA4E3), Color(0xFFA2EBE6), Color(0xFFF17D7D)];

    return SmartRefresher(
        controller: controller.refreshController,
        enablePullDown: true,
        onRefresh: () async {
          controller.onInit();
          controller.refreshController.refreshCompleted();
        },
        child: SingleChildScrollView(
        child:Column(
      children: [
        BannerView1(banner: controller.homeData.value.banner),
        const SizedBox(height: 20,),
        Stack(
          children: [
            Container(
              height: 220,
              padding: const EdgeInsets.all(5),
              margin: const EdgeInsets.all(8),
              alignment: Alignment.bottomCenter,
              decoration: BoxDecoration(
                color: AppColors.primary,
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(-5, 5),
                  ),
                ],
              ),
              child: CustomButton(cornerRadius: 0,
                height: 30,
                onPressed: (){
                  setState(() {
                    controller.viewBooking.value=!controller.viewBooking.value;
                  });
                },
                textStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15
                ),
                title: 'View Bookings',),
            ),
            Container(
              width: MediaQuery.sizeOf(context).width,
              height: 180,

              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(23),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(-5, 5),
                  ),
                ],
              ),
              child:Column(
                children: [

                     Wrap(
          direction: Axis.vertical,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: List.generate(bookingKeys.length, (index) {
            final id = bookingKeys[index];
            final label = nameList[index];
            final count = bookingMap[id] ?? 0;

            return Column(
              children: [
                if (index == 0 && count > 0)
                  ClipRRect(
                    borderRadius: const BorderRadius.horizontal(
                      left: Radius.circular(30),
                      right: Radius.circular(30),
                    ),
                    child: Container(
                      width: 300,
                      height: 20,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white, width: 1),
                      ),
                      child: Row(
                        children: List.generate(3, (i) {
                          return Expanded(
                            flex: (screenWidth / 3).round(),
                            child: Container(color: palette[i]),
                          );
                        }),
                      ),
                    ),
                  ),
                const SizedBox(height: 1),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  width: screenWidth / 1.2,
                  height: 35,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white),
                    boxShadow: [
                      BoxShadow(
                        color: palette[index],
                        offset: const Offset(-10, 0),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(text: label),
                      CustomText(
                        text: "$count",
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        )

                  // Wrap(
                  //   direction: Axis.vertical,
                  //   crossAxisAlignment: WrapCrossAlignment.start,
                  //   children: List.generate(palette.length, (index) {
                  //     final allBookings = controller.homeData.value.allBooking;
                  //     final count = (allBookings != null && allBookings.length > index)
                  //         ? int.tryParse(allBookings[index].count.toString()) ?? 0
                  //         : 0;
                  //     final allBookingCountStr = count.toString();
                  //
                  //     final screenWidth = MediaQuery.sizeOf(context).width;
                  //
                  //     return Column(
                  //       children: [
                  //         if (index == 0 && count > 0)
                  //           ClipRRect(
                  //             borderRadius: const BorderRadius.horizontal(
                  //               left: Radius.circular(30),
                  //               right: Radius.circular(30),
                  //             ),
                  //             child: Container(
                  //               width: 300,
                  //               height: 20,
                  //               decoration: BoxDecoration(
                  //                 border: Border.all(color: Colors.white, width: 1),
                  //               ),
                  //               child: Row(
                  //                 children: List.generate(3, (i) {
                  //                   return Expanded(
                  //                     flex: (screenWidth / count).round(),
                  //                     child: Container(color: palette[i]),
                  //                   );
                  //                 }),
                  //               ),
                  //             ),
                  //           ),
                  //         const SizedBox(height: 1),
                  //         Container(
                  //           margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                  //           padding: const EdgeInsets.symmetric(horizontal: 10),
                  //           width: screenWidth / 1.2,
                  //           height: 35,
                  //           alignment: Alignment.center,
                  //           decoration: BoxDecoration(
                  //             color: Colors.white,
                  //             borderRadius: BorderRadius.circular(10),
                  //             border: Border.all(color: Colors.white),
                  //             boxShadow: [
                  //               BoxShadow(
                  //                 color: palette[index],
                  //                 offset: const Offset(-10, 0),
                  //               ),
                  //             ],
                  //           ),
                  //           child: Row(
                  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //             children: [
                  //               CustomText(
                  //                 text: nameList.length > index ? "Bookings ${nameList[index]}" : "N/A",
                  //               ),
                  //               CustomText(
                  //                 text: allBookingCountStr,
                  //                 color: Colors.black,
                  //                 fontWeight: FontWeight.bold,
                  //               ),
                  //             ],
                  //           ),
                  //         ),
                  //       ],
                  //     );
                  //   }),
                  // )
                ],
              ),
            )
          ],
        ),
        const SizedBox(height: 20,)
      ],
    )));
  }

  secondChild() {
    return const BookingScreen();
  }

  Future<void> play() async {
    // AudioPlayer player=AudioPlayer();
    //
    // await player.setAsset('assets/sound/bell.mp3');
    // player.play();
  }
}
