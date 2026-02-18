import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'AppColors.dart';
import 'CustomButton.dart';
import 'CustomText.dart';

class CustomAlertDialog extends StatefulWidget {
  final String title;
  final String message;
  final double minWidth,minHeight;
  final String buttonText,buttonText2;
  final VoidCallback onTap,onTap2;

  const CustomAlertDialog({super.key,
    required this.title,
    required this.message,
    required this.buttonText,
    required this.minHeight,
    required this.minWidth,
    required this.buttonText2,
    required this.onTap,
    required this.onTap2,

  });

  @override
  State<CustomAlertDialog> createState() => _CustomAlertDialogState();
}

class _CustomAlertDialogState extends State<CustomAlertDialog> with SingleTickerProviderStateMixin  {
  late final AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 5,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: CustomText(text: widget.title,fontSize: 25,fontWeight: FontWeight.w800,),
        ),
        const SizedBox(height: 5,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: CustomText(text: widget.message,fontSize: 15,fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10,),
        Row(
          children: [
            Expanded(
              child: CustomButton(
                  cornerRadius: 20,
                  height: widget.minHeight,
                  width: widget.minWidth,
                  backgroundColor: Theme.of(context).primaryColor,
                  borderColor: Theme.of(context).disabledColor.withOpacity(0.2),
                  textStyle: const TextStyle(
                      fontSize: 16,
                      color: Colors.white
                  ),
                  onPressed: widget.onTap,
                  title:  widget.buttonText),
            ),
            Expanded(
              child: CustomButton(cornerRadius: 20,
              height: widget.minHeight,
              width: widget.minWidth,
                  backgroundColor: CupertinoColors.white,
                  borderColor: Theme.of(context).disabledColor.withOpacity(0.2),
              textStyle: const TextStyle(
                fontSize: 16,
                color: CupertinoColors.black
              ),
              onPressed: widget.onTap2,
              title:  widget.buttonText2),
            )
          ],
        ),
        const SizedBox(height: 10,),

      ],
    ) .animate(
      autoPlay: false,
      controller: _controller,
    )
        .blurXY(begin: 0, end: 50, duration: 600.ms, curve: Curves.easeInOut)
        .scaleXY(begin: 1, end: 0.6)
        .fadeOut(
      begin: 1,
    );
  }
}