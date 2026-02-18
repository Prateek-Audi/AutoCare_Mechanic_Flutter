// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:math';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mechanic/widgets/AppImage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../widgets/AppColors.dart';


class AnimatedOnBoardWidget extends StatelessWidget {
  final Duration dishPlayDuration;
  final Duration leavesDelayDuration;
  final String imagePath;
  const AnimatedOnBoardWidget({
    super.key,
    required this.dishPlayDuration,
    required this.leavesDelayDuration,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 30),
            //margin: const EdgeInsets.only(top: 45),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                  color: Colors.grey.shade400.withOpacity(0.1), // set border color
                  width: 1.5),
              // borderRadius: const BorderRadius.all(
              //     Radius.circular(10.0)),
              // boxShadow:  const <BoxShadow>[
              //   BoxShadow(
              //     color: AppColors.primary,
              //     blurRadius: 2.0,
              //     spreadRadius: 0,
              //     offset: Offset(1.0, 1.0),
              //   ),
              // ],
            ),

            child: Image.asset(
              imagePath,
              fit: BoxFit.contain,
              height: 340,
            )).animate().scaleXY(
            begin: 0,
            end: 1,
            duration: dishPlayDuration,
            curve: Curves.easeInOutCubic),
      ],
    );
  }
}
