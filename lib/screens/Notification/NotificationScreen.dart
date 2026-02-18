import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:intl/intl.dart';
import 'package:mechanic/screens/order_history/booking_history.dart';
import 'package:mechanic/widgets/AppColors.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../controller/NotificationController.dart';
import '../../model/NotificationModel.dart';
import '../../widgets/AppImage.dart';
import '../../widgets/CustomText.dart';


class NotificationScreen extends StatelessWidget {
  // final NotificationController _controller = Get.put(NotificationController());

  NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        leading: IconButton(onPressed: (){ Get.back();},icon: const Icon(Icons.arrow_back_ios),),
        title: const CustomText(text: 'Notifications'),
      ),
      body:  GetBuilder(
        init: NotificationController(),
        builder: (controller) {
          return Obx(
                  () => Skeletonizer(
                    enabled: controller.isLoading.value,
                    child: controller.isLoading.value?
                    ListView.builder(
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return notificationCard(NotificationData.fromJson({"":""}));
                      },
                    )
                        :
                    controller.notificationModel.isEmpty?
                    SizedBox(
                      height: MediaQuery.of(context).size.height,
                      child: SvgPicture.asset("assets/images/emptyInbox.svg",color: AppColors.redColor,colorFilter: const ColorFilter.srgbToLinearGamma(),),
                    ):ListView.builder(
                      physics:const BouncingScrollPhysics(),
                      itemCount: controller.notificationModel.length,
                      itemBuilder: (context, index) {
                        var data = controller.notificationModel[index];
                        return notificationCard(data);
                      },
                    )


            ),
          );
        }
      ),
    );
  }

  Widget notificationCard(NotificationData data) {
    return InkWell(
      onTap: (){
        Get.to(()=>const BookingScreen());
      },
      child: Container(
        height: 100,
        margin: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.rectangle,
          border: Border.all(
              color: Colors.grey.shade400.withOpacity(0.1), // set border color
              width: 1.5),
          borderRadius: const BorderRadius.all(
              Radius.circular(10.0)),
          boxShadow:  <BoxShadow>[
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              blurRadius: 5.0,
              offset: const Offset(0.0, 2.0),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.topRight,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
              child: CustomText(text:
              data.createdAt != null
              ? DateFormat('dd-MM-yyyy hh:mm a').format(
                  DateTime.parse(
                    data.createdAt.toString()).add(const Duration(hours: 5, minutes: 30)) // convert to IST
              )
            : "",

        fontSize: 10,color: Colors.grey.withOpacity(0.9),fontWeight: FontWeight.w500,),
            ),
            ListTile(
              contentPadding: const EdgeInsets.all(16.0),
              leading: Image.asset(AppImages.dasLogo,width: 50,height: 50,),
              title:CustomText(text:
              "${data.title}".toUpperCase(),
                fontSize: 18,
                fontWeight: FontWeight.w500,),
              subtitle: CustomText(text:
              "${data.body}",maxLine: 3,),

            ),
          ],
        ),
      ),
    );
  }
}