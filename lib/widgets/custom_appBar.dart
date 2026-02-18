import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mechanic/controller/profile_controller.dart';
import 'package:mechanic/screens/Notification/NotificationScreen.dart';

import '../controller/location_controller.dart';
import 'Strings.dart';

class CustomAppBar extends StatelessWidget {
  GlobalKey<ScaffoldState> globalKey;
  CustomAppBar({super.key, required this.globalKey});

  @override
  Widget build(BuildContext context) {
    var controller=Get.put(LocationController());
    var profileController=Get.put(ProfileController());

    var box=GetStorage();
    return Obx(()=>
        AppBar(
          toolbarHeight: 80,
          automaticallyImplyLeading: false,
          title: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "Welcome ",
                  style: TextStyle(fontSize: 16,color: Theme.of(context).primaryColor,), // normal font size
                ),
                TextSpan(
                  text: box.read('name')??"User\n",
                  style: TextStyle(fontSize: 19, color: Theme.of(context).primaryColor,), // large font size and bold
                ),
                TextSpan(
                  text: "\n${controller.addressController.value.text??"Current Location"}",
                  style: TextStyle(fontSize: 10, color: Colors.grey,), // large font size and bold
                ),
              ],
            ),
            textAlign: TextAlign.start,
            maxLines: 2,
          ),
          leadingWidth: 80,
          leading: IconButton(
            padding: const EdgeInsets.all(2),
            style: IconButton.styleFrom(
                backgroundColor: Theme.of(context).disabledColor.withOpacity(0.1),
                fixedSize: const Size(50, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50)
                )
            ),
            onPressed: (){
              globalKey.currentState!.openDrawer();
            },
            icon:  ClipRRect(
              borderRadius: BorderRadius.circular(60),
              child: profileController.profileData.value.image != null
                  ? Image.network(Strings.imageUrl+profileController.profileData.value.image.toString(),
                  height: 80,
                  width: 80,
                  errorBuilder:((context,v,b){
                    return Image.asset(
                      "assets/images/lapCare.png",
                      height: 64,
                      width: 64,
                      fit: BoxFit.cover,
                    );})
              )
                  : Icon(Icons.person,color:Theme.of(context).primaryColor,size: 35,),
            ),),
          actions: [
            InkWell(
              onTap: (){
                Get.to(()=>NotificationScreen());
              },
              child: SvgPicture.asset("assets/icons/notification.svg",
                height: 21,),
            ),
            const SizedBox(width: 20,)
          ],
    ));
  }
}
