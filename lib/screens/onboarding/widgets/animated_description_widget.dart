// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:mechanic/widgets/AppColors.dart';
import 'package:mechanic/widgets/CustomText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedDescriptionWidget extends StatelessWidget {
  final Duration descriptionPlayDuration;
  final Duration descriptionDelayDuration;
  final String title;
  const AnimatedDescriptionWidget({
    super.key,
    required this.descriptionPlayDuration,
    required this.descriptionDelayDuration, required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 40,
        ),
        child: CustomText(text:
          title,
          maxLine: 3,
          align: TextAlign.center,
          fontWeight: FontWeight.w800,
          fontSize: 28,
          fontFamily: "audioWide",
          color: AppColors.primary,
        )
            .animate()
            .slideY(
                begin: 0.1,
                end: 0,
                delay: 350.ms + 400.ms,
                duration: descriptionPlayDuration,
                curve: Curves.easeInOutCubic)
            .scaleXY(
                begin: 0,
                end: 1,
                delay: descriptionDelayDuration,
                duration: descriptionPlayDuration,
                curve: Curves.easeInOutCubic));
  }
}
