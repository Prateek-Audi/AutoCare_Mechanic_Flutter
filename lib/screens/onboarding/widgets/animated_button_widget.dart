// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../widgets/AppColors.dart';


class AnimatedButtonWidget extends StatelessWidget {
  final Duration buttonDelayDuration;
  final Duration buttonPlayDuration;
  final String title;
  const AnimatedButtonWidget({
    super.key,
    required this.buttonDelayDuration,
    required this.buttonPlayDuration,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            child: Container(
                    width: double.infinity,
                    height: 60,
                    alignment: Alignment.center,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20)),
                    child: AnimatedTextWidget(
                        buttonPlayDuration: buttonPlayDuration,
                        buttonDelayDuration: buttonDelayDuration,
                    title:title))
                .animate()
                .slideY(
                    begin: 2,
                    end: 0,
                    delay: buttonDelayDuration,
                    duration: buttonPlayDuration,
                    curve: Curves.easeInOutCubic),
          )
        ],
      );
  }
}

class AnimatedTextWidget extends StatelessWidget {
  final Duration buttonPlayDuration;
  final Duration buttonDelayDuration;
  final String title;
  const AnimatedTextWidget({
    super.key,
    required this.buttonPlayDuration,
    required this.buttonDelayDuration, required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Text(title.toUpperCase(),
          maxLines: 2,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: Colors.white,
          )),
    ).animate().scaleXY(
        begin: 0,
        end: 1,
        delay: buttonDelayDuration + 300.ms,
        duration: buttonPlayDuration,
        curve: Curves.easeInOutCubic);
  }
}
