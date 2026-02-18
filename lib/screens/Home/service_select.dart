
import 'package:mechanic/widgets/CustomText.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../widgets/AppImage.dart';

class ServiceSelectionWidget extends StatelessWidget {
  final Duration descriptionPlayDuration;
  final Duration descriptionDelayDuration;
  final ValueChanged<String> onProfileSelected;
  final String? selected;

  const ServiceSelectionWidget({
    super.key,
    required this.descriptionPlayDuration,
    required this.descriptionDelayDuration,
    required this.onProfileSelected,
    this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final profiles = [
      {'title': 'Car', 'description': '','image':"assets/icons/car_icon.png"},
      {'title': 'Two\nWheeler', 'description': '','image':"assets/icons/bike_icon.png"},
      {'title': 'Light \nCommercial Vehicle\n (LCV)', 'description': '','image':"assets/icons/lcv_icon.png"},
      {'title': 'Heavy \nCommercial Vehicle\n (HCV)', 'description': '','image':"assets/icons/hcv_icon.png"},
    ];

    return Stack(
      children: [
        // Column(
        //   mainAxisAlignment: MainAxisAlignment.end,
        //   mainAxisSize: MainAxisSize.max,
        //   crossAxisAlignment: CrossAxisAlignment.center,
        //   children: [
        //     Image.asset(AppImages.splashIcon,height: 100,),
            // Image.asset("assets/images/tow_truck.png",color: Colors.grey.withOpacity(0.5),filterQuality: FilterQuality.high,
            //   colorBlendMode: BlendMode.dst,height: 200,)
        //   ],
        // ),
        GridView.builder(
          physics: const BouncingScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Number of columns
            crossAxisSpacing: 10, // Spacing between columns
            mainAxisSpacing: 10, // Spacing between rows
            childAspectRatio: 0.9, // Aspect ratio of the grid items
          ),
          padding: const EdgeInsets.all(10),
          itemCount: profiles.length,
          itemBuilder: (context, index) {
            final profile = profiles[index];
            return ProfileOptionWidget(
              selected:selected==profile['title']!?true:false,
              title: profile['title']!,
              description: profile['description']!,
              image: profile['image']!,
              descriptionPlayDuration: descriptionPlayDuration,
              descriptionDelayDuration: descriptionDelayDuration,
              onSelected: () => onProfileSelected(profile['title']!),
            );
          },
        ),
      ],
    );
  }
}

class ProfileOptionWidget extends StatelessWidget {
  final String title;
  final String description;
  final Duration descriptionPlayDuration;
  final Duration descriptionDelayDuration;
  final VoidCallback onSelected;
  final bool selected;
  final String image;

  const ProfileOptionWidget({
    super.key,
    required this.title,
    required this.description,
    required this.descriptionPlayDuration,
    required this.descriptionDelayDuration,
    required this.onSelected,
    required this.selected,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelected,
      child: Container(
        // padding: const EdgeInsets.all(16),
        // margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: selected?Theme.of(context).primaryColor:Colors.transparent,
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 50,
              width: MediaQuery.of(context).size.width/2,
              child: Image.asset(
                image,
                height: 70,
                width: MediaQuery.of(context).size.width/2,
                color: selected?Theme.of(context).canvasColor.withOpacity(0.9):Colors.black,
              ),
            ),
            Text(
             title,
            textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: !selected?Colors.black:Colors.white,
              ),
            ),

          ],
        ),
      ).animate(
        delay: descriptionDelayDuration,
      ).fadeIn(),
    );
  }
}
