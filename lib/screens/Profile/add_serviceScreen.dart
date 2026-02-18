import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mechanic/widgets/utils.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../controller/vehicle_controller.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/CustomButton.dart';
import '../../widgets/CustomText.dart';


final List<dynamic> services = [
  {"title": "Engine Related Services", "subtitle": "Powering Your Drive with Precision", "image": "assets/icons/Battery.png"},
  {"title": "Wheel Related Services", "subtitle": "Grip the Road with Confidence", "image": "assets/icons/flat_tyre2.png"},
  {"title": "Body Related Services", "subtitle": "Driving Excellence, One Service at a Time", "image": "assets/icons/car_towing.png"},
  {"title": "Electric Related Services", "subtitle": "Energizing Your Drive", "image": "assets/icons/spark.png"},
  {"title": "AC Related Services", "subtitle": "Keeping You Cool, No Matter the Heat", "image": "assets/icons/car_ac.png"},
  {"title": "Others", "subtitle": "Other Services", "image": "assets/icons/flat_tyre.png"},
  // Add more services to the list
];

class AddServicePage extends StatelessWidget {
  bool isEdit;
   AddServicePage({super.key, required this.isEdit});

  @override
  Widget build(BuildContext context) {

    var controller=Get.put(VehicleController());
    return Obx(
            () => Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          leading: IconButton(onPressed: (){Get.back();}, icon: const Icon(CupertinoIcons.back,)),
        ),
        backgroundColor: AppColors.whiteColor,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton:  Visibility(
          // visible: _selectedServiceIndex!=-1,
            child: CustomButton(cornerRadius: 20,
              height: 50,
              onPressed: (){
              if(controller.selectedTransportTypes.isNotEmpty&&controller.selectedTransportTypes.isNotEmpty) {
                // controller.submitService();
              }else{
                Utils.showSnackBar("Select Valid", "Please Select Valid Options.");
              }
              },
              backgroundColor: AppColors.primary,title: "Continue",)),
        body:  Skeletonizer(
            enabled: controller.isLoading.value,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title Section
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    leading: Image.asset(
                      "assets/icons/vehicles.png",
                      color: AppColors.primary,
                      width: 50,
                    ),
                    title: const CustomText(
                      text: "Select Your Services",
                      fontFamily: 'Righteous',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  // Services List
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 1.6,
                    child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.services.length,
                      itemBuilder: (context, index) {
                        var data = controller.services[index];
                        bool isSelected = controller.selectedServiceIndices.contains(index);

                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                          child: ListTile(
                            onTap: () => controller.onServiceSelected(index),
                            // leading: SizedBox(
                            //   width: 30,
                            //   child: Image.asset(services[index]['image'], width: 10),
                            // ),
                            title: CustomText(
                              text: "${data.name}".capitalizeFirst.toString(),
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            subtitle: CustomText(
                              text: "${data.title}".capitalizeFirst.toString(),
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                            ),
                            trailing: Checkbox(
                              value: isSelected,
                              onChanged: (bool? value) => controller.onServiceSelected(index),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Transport Selection Prompt
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    child: Text(
                      "Select the transport for which you provide services for?",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                  ),

                  // Transport Types Grid
                  SizedBox(
                    height: 200,
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: controller.typeData?.length,
                      itemBuilder: (context, index) {
                        String? transport = controller.typeData?[index].name;
                        bool isSelected = controller.selectedTransportTypes.contains(transport);

                        return GestureDetector(
                          onTap: () => controller.onTransportTypeSelected(transport!),
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primary : Colors.white,
                              border: Border.all(
                                color: isSelected ? Colors.white : Colors.grey,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: CustomText(
                                text: transport == "heavy commercial vehicle"
                                    ? "HCV"
                                    : transport == "light commercial vehicle"
                                    ? "LCV"
                                    : transport?.capitalizeFirst.toString() ?? "",
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 250),
                ],
              ),
            ),
          ),
        ));
  }
}

