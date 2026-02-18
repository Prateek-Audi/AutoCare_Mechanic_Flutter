import 'package:flutter/material.dart';
import 'AppColors.dart';
import 'CustomText.dart';


class CustomButton extends StatelessWidget {
  final String? title;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final MainAxisAlignment? alignment;
  final bool isLoading;
  final TextAlign? textAlign;
  final double? height;
  final double? width;
  final double? elevation;
  final double? borderWidth;
  final double cornerRadius;
  final double? paddingTop;
  final Color? backgroundColor;
  final Color? borderColor;

  final TextStyle? textStyle;

  final VoidCallback? onPressed;

  const CustomButton({super.key,
    this.title,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.height,
    this.width,
    this.paddingTop,
    this.borderWidth,
    this.textAlign,
    required this.cornerRadius,
    this.backgroundColor,
    this.borderColor,
    this.elevation,
    this.textStyle,
    this.onPressed,
    this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only (top: paddingTop!=null?paddingTop!:10, left: 25, right: 25),
      height: height,
      width: width ?? double.infinity,
      child: MaterialButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cornerRadius),
            side: BorderSide(
            color: borderColor ?? Colors.transparent,
            width: borderWidth ?? 0,
          ),
        ),
        color: backgroundColor,
        elevation: elevation?? 3,
        padding: const EdgeInsets.all(0),
        disabledColor: Colors.grey.withOpacity(0.3),
        onPressed: isLoading?null:onPressed,
        child: _buildChildWidget(),
      ),
    );
  }

  Widget _buildChildWidget() {
    if (isLoading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          color: backgroundColor == Colors.white ? Colors.black : AppColors.primary,
        ),
      );
    } else {
      return Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: alignment ?? MainAxisAlignment.center,
        children: [
          if (leadingIcon != null) leadingIcon!,
          if (title != null)
            Flexible(
              child: CustomText(
                text: title!,
                align: textAlign ?? TextAlign.center,
                fontSize: textStyle?.fontSize ?? 16,
                fontWeight: FontWeight.w700,
                color: textStyle?.color ?? AppColors.whiteColor,
              ),
            ),
          if (trailingIcon != null)
            Padding(
              padding: const EdgeInsets.only(left: 8.0), // Add space if needed
              child: trailingIcon!,
            ),
        ],
      );
    }
  }
}