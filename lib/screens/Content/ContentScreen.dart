import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../controller/content_controller.dart';
import '../../widgets/AppImage.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/Strings.dart';
import 'contact_us_screen.dart';


class ContentScreen extends StatelessWidget {
  String tag;
  ContentScreen({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder(
          init: ContentController(tag),
          builder:  (controller) {
            return Obx(() =>  Skeletonizer(
              enabled: controller.isLoading.value,
              child: CustomScrollView(
                slivers: <Widget>[
                  SliverAppBar(
                    expandedHeight: 150,
                    pinned: true,
                    toolbarHeight: 60,
                    centerTitle: true,
                    leading: IconButton(
                      icon: const Icon(CupertinoIcons.back, size: 24),
                      onPressed: () {
                        Get.back();
                      },
                    ),
                    flexibleSpace: FlexibleSpaceBar(
                      centerTitle: true,
                      title: ListTile(
                        title:  Image.asset(
                          AppImages.dasLogo,
                          height: 50,
                          width: 50,
                        ),
                        subtitle: const CustomText(text:
                        Strings.appName,
                          fontSize: 16,
                          align: TextAlign.center,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    backgroundColor: Colors.white,
                    shadowColor: Colors.grey.withOpacity(0.2),
                    surfaceTintColor: Colors.white,
                  ),
                   SliverToBoxAdapter(
                    child: SizedBox(
                      child:  Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: HtmlWidget(
                            controller.data.value.description?? Strings.longLoremIpsumText,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
                        ),
            );
        }
      ),
    );
  }
}
