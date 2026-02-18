import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mechanic/model/profile_model.dart';
import 'package:mechanic/model/service_model.dart';
import 'package:mechanic/screens/Profile/add_serviceScreen.dart';
import 'package:mechanic/widgets/AppImage.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../controller/vehicle_controller.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/CustomButton.dart';
import '../../widgets/CustomText.dart';
import '../Profile/add_service.dart';

class VehicleServiceScreen extends StatefulWidget {
  final String? id;
  final List<VendorService>? data;

  const VehicleServiceScreen({super.key, this.id, this.data});

  @override
  State<VehicleServiceScreen> createState() => _VehicleServiceScreenState();
}

class _VehicleServiceScreenState extends State<VehicleServiceScreen> {
  final List<String> selectedServiceIndices = [];
  final bool isEdit = false;

  @override
  void initState() {
    super.initState();
    widget.data?.forEach((element) {
      onServiceSelected(element.id.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VehicleController>(
      init: VehicleController(),
      builder: (controller) {
        return SmartRefresher(
          enablePullDown: true,
          enablePullUp: false,
          onRefresh: controller.onInit,
          controller: controller.refreshController.value,
          child: Scaffold(
            backgroundColor: AppColors.whiteColor,
            appBar: AppBar(
              backgroundColor: Colors.white,
              automaticallyImplyLeading: false,
              leading: IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(CupertinoIcons.back),
              ),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            floatingActionButton: Obx(() => Skeletonizer(
              enabled: controller.isLoading.value,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextButton.icon(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    fixedSize: Size(MediaQuery.of(context).size.width, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  onPressed: () => Get.to(() => AddServiceScreen(isEdit: true)),
                  icon: Image.asset(
                    AppImages.updateIcon,
                    color: AppColors.whiteColor,
                    scale: 20,
                  ),
                  label: const CustomText(
                    text: "Update Service",
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            )),
            body: Obx(() => Skeletonizer(
              enabled: controller.isLoading.value,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                      leading: Image.asset(
                        "assets/icons/vehicles.png",
                        color: AppColors.primary,
                        width: 50,
                      ),
                      title: const CustomText(
                        text: "My Service",
                        fontFamily: 'Righteous',
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.isLoading.value ? 6 : controller.services.length,
                      itemBuilder: (context, index) {
                        if (controller.isLoading.value) {
                          return myServiceCard(
                            ServiceData.fromJson({"": ""}),
                            true,
                            controller,
                          );
                        } else {
                          var data = controller.services[index];
                          bool isSelected = selectedServiceIndices.contains(data.id);
                          return myServiceCard(data, isSelected, controller);
                        }
                      },
                    ),
                  ],
                ),
              ),
            )),
          ),
        );
      },
    );
  }

  void onServiceSelected(String type) {
    setState(() {
      if (selectedServiceIndices.contains(type)) {
        selectedServiceIndices.remove(type);
      } else {
        selectedServiceIndices.add(type);
      }
    });
  }

  Widget myServiceCard(ServiceData data, bool isSelected, VehicleController controller) {
    return Visibility(
      visible: isSelected,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
        child: ListTile(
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
          trailing: Visibility(
            visible: isEdit,
            child: Checkbox(
              value: isSelected,
              onChanged: (bool? value) => onServiceSelected(data.id.toString()),
            ),
          ),
        ),
      ),
    );
  }
}
