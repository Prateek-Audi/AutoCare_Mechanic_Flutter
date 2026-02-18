import 'package:mechanic/controller/profile_controller.dart';
import 'package:mechanic/screens/Profile/create_profile.dart';
import 'package:mechanic/screens/about_us/about_screen.dart';
import 'package:mechanic/screens/document/my_document.dart';
import 'package:mechanic/screens/help_center/help_screen.dart';
import 'package:mechanic/screens/refer_and_earn/refer_screen.dart';
import 'package:mechanic/widgets/AppColors.dart';
import 'package:mechanic/widgets/CustomButton.dart';
import 'package:mechanic/widgets/CustomText.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../widgets/CustomAlertDialog.dart';
import '../../widgets/Strings.dart';
import '../Content/ContentScreen.dart';
import '../Content/contact_us_screen.dart';
import '../Login/LoginScreen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    var box=GetStorage();
    var controller=Get.put(ProfileController());

    return Drawer(
      width: MediaQuery.sizeOf(context).width,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: IconButton(onPressed: (){
            Get.back();
          }, icon: const Icon(CupertinoIcons.back)),
          title: const CustomText(text: "Profile",fontWeight: FontWeight.w500,),
        ),
        body: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            Divider(thickness: 2,height: 20,indent: 0,endIndent: 0,color: CupertinoColors.black.withOpacity(0.05),),
            Container(
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.only(left: 30,top: 20,bottom: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(60),

                    child: controller.profileData.value.image != null
                        ? Image.network(Strings.imageUrl+controller.profileData.value.image.toString(),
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
                        : Container(
                        padding: const EdgeInsets.all(10),
                        decoration:  BoxDecoration(
                          shape: BoxShape.circle,
                          color: CupertinoColors.white,
                          border: Border.all(color: AppColors.primary,width: 0.5),

                        ),
                        child: const Icon(Icons.person,color:Colors.grey,size: 70,)),
                  ),
                  const SizedBox(width: 10,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: box.read('name'),
                              style: const TextStyle(fontSize: 16,color: AppColors.primary,fontWeight: FontWeight.bold), // normal font size
                            ),

                          ],
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                      ),
                      CustomText(text: box.read('email')),
                    ],
                  ),
                ],
              ),
            ),
            CustomButton(cornerRadius: 10,
            backgroundColor: AppColors.primary,
            title: 'Edit Profile',
            textStyle: const TextStyle(
              fontSize: 14,
              wordSpacing: 2
            ),
            onPressed: (){
              Get.to(()=>CreateProfile(mobile: box.read('phone'), isEdit: true));
            },),
            const SizedBox(height: 20,),
            // Divider(),
            // const SizedBox(height: 20,),

            shopDetailCard(
              shopName: controller.profileData.value.shopName?.capitalize ?? "LapCare Workshop",
              imageUrls: (controller.profileData.value.gallery ?? [])
                  .map((img) => Strings.imageUrl + img.toString()).toList(),
              onTap: () {
                // Optional navigation
              },
            ),

            ListTile(
              contentPadding:const EdgeInsets.symmetric(horizontal: 20),
              leading: const Icon(Icons.support_agent,color: AppColors.primary,size: 24,),
              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios_outlined)),
              title: const CustomText(text: 'Contact Us',fontWeight: FontWeight.w500,),
              onTap: () {
                // Navigate to about us page
                Get.to(()=> ContactUsScreen(data: controller.profileData.value,));
              },
            ),
            ListTile(
              contentPadding:const EdgeInsets.symmetric(horizontal: 20),
              leading: const Icon(Icons.info,color: AppColors.primary,size: 24,),
              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios_outlined)),
              title: const CustomText(text: 'About Us',fontWeight: FontWeight.w500,color: Colors.black,),
              onTap: () {
                // Navigate to about us page
                Get.to(()=> ContentScreen(tag: 'about_us',));

              },
            ),
            ListTile(
              contentPadding:const EdgeInsets.symmetric(horizontal: 20),
              leading: const Icon(Icons.delete,color: AppColors.primary,size: 24,),
              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios_outlined)),
              title: const CustomText(
                text: Strings.accountDel,
                fontWeight: FontWeight.w500,),
              onTap: () {
                // Navigate to about us page
                Get.dialog(
                  Dialog(
                    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                    surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
                    insetPadding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height/2.98, horizontal: 50),
                    child: CustomAlertDialog(
                      title: ' Delete Account',
                      message: "Are you sure you want to delete your account? This action cannot be undone.",
                      buttonText: 'No',
                      buttonText2: "Yes",
                      onTap: () {
                        Get.back();
                      },
                      minHeight: 30,
                      minWidth: 70,
                      onTap2: () {
                        controller.logoutApi();

                      },
                    ),
                  ),
                );
                },
            ),
            ListTile(
              contentPadding:const EdgeInsets.symmetric(horizontal: 20),
              trailing: IconButton(onPressed: (){}, icon:const Icon(Icons.arrow_forward_ios_outlined)),
              leading: Container(
                height: 20,
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle
                  ),child: const Icon(Icons.power_settings_new,color: AppColors.whiteColor,size: 12,)),
              title: const CustomText(text: 'Log Out',fontWeight: FontWeight.w500,color: CupertinoColors.black,),
              onTap: () {
                // Log out functionality
                Get.back();
                Get.dialog(
                  Dialog(
                    backgroundColor: Colors.white,
                    surfaceTintColor: Colors.white,
                    insetPadding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height/2.8, horizontal: 50),
                    child: CustomAlertDialog(
                      title: 'Are you sure?',
                      message: ' You want to Logout',
                      buttonText: 'Logout',
                      buttonText2: "Cancel",
                      onTap2: () {
                        Get.back();
                      },
                      minHeight: 30,
                      minWidth: MediaQuery.of(context).size.width/4.3,
                      onTap: () {
                        box.erase();
                        Get.offAll(()=>const LoginScreen());
                      },
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
  Widget shopDetailCard({
    required String shopName,
    required List<String> imageUrls,
    void Function()? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: CupertinoColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
          // border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Shop Name
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.workspace_premium_outlined,color: AppColors.primary,),
              // trailing: IconButton(onPressed: (){}, icon: CustomText(text: "Update",color: AppColors.primary,)),
              title: CustomText(
                text: shopName,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            /// Scrollable Image List
            SizedBox(
              height: 80,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: imageUrls.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap:(){
                      showDialog(
                        context: context,
                        builder: (_) => Dialog(
                          backgroundColor: Colors.transparent,
                          child: GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: InteractiveViewer(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  imageUrls[index],
                                  width: 100,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    width: 100,
                                    height: 80,
                                    color: Colors.grey.shade200,
                                    child: const Icon(Icons.image_not_supported, color: AppColors.primary),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        imageUrls[index],
                        width: 100,
                        height: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 100,
                          height: 80,
                          color: Colors.grey.shade200,
                          child: const Icon(Icons.image_not_supported, color: AppColors.primary),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

}