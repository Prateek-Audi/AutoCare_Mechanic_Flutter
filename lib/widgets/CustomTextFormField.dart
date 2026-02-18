
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'AppColors.dart';

class CustomTextFormField extends StatelessWidget {
  final bool? obscuringText;
  final String? initialValue;
  final String? labelText;
  final String? hintText;
  final String? Function(String?)? val;
  final void Function(String)? onChanged;
  final Widget? suffixIcon;
  final Widget? suffixWidget;
  final Widget? prefixIcon;
  final TextInputType? inputType;
  final List<TextInputFormatter>? inputFormatter;
  final bool readOnly;
  final TextEditingController? textEditingController;
  final int? maxLength;
  final bool? enable;
  final int? maxLines;
  final double? radius;
  final void Function(String)? submit;
  final bool onTap;
  final Function() onClick;


  const CustomTextFormField(
      {super.key,
        this.obscuringText,
        this.initialValue,
        this.labelText,
        this.radius,
        this.hintText,
        this.prefixIcon,
        this.suffixIcon,
        this.suffixWidget,
        this.textEditingController,
        this.inputType,
        this.val,
        required this.onClick,
        this.onChanged,
        this.maxLength,
        required this.onTap,
        this.inputFormatter,
        required this.readOnly,
        this.enable,
        this.submit,
        this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 100,
      margin: const EdgeInsets.only(top: 10,left: 5,right: 5),
      padding:const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.rectangle,
        border: Border.all(
            color: Colors.grey.shade400.withOpacity(0.1), // set border color
            width: 1.5),
        borderRadius: const BorderRadius.all(
            Radius.circular(10.0)),
        boxShadow:  <BoxShadow>[
          BoxShadow(
            color: Colors.black12.withOpacity(0.1),
            blurRadius: 5.0,
            offset: const Offset(0.0, 0.0),
          ),
        ],
      ),
      child: TextFormField(
        onTap: onTap==true?onClick:null,
        obscureText: obscuringText??false,
        maxLines: maxLines,
        onSaved: (value) => submit,
        enabled: enable,
        validator: val,
        initialValue: initialValue,
        controller: textEditingController,
        keyboardType: inputType,
        maxLength: maxLength,
        readOnly: readOnly,
        onChanged: onChanged,
        textInputAction: TextInputAction.next,
        inputFormatters: inputFormatter,
        style: GoogleFonts.mulish(fontSize: 15, color: Colors.black),
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          // filled: true,
          suffixIcon: suffixIcon,
          suffix: suffixWidget,
          prefixIcon: prefixIcon,
          contentPadding:
          const EdgeInsets.symmetric(vertical: 10.0, horizontal: 12.0),
          hintStyle: const TextStyle(
            color: AppColors.blackColor,
            fontSize: 15,
          ),
          labelStyle: const TextStyle(
            color: AppColors.blackColor,
            fontSize: 15,
            fontWeight: FontWeight.w400
          ),
          border:  OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(radius!=null?radius!:5)),
              borderSide: const BorderSide(color: Colors.white)),
          disabledBorder:  OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(radius!=null?radius!:5)),
              borderSide: const BorderSide(color: Colors.white)),
          enabledBorder:  OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(radius!=null?radius!:5)),
              borderSide: const BorderSide(color: Colors.white)),
          focusedBorder:  OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(radius!=null?radius!:5)),
            borderSide: const BorderSide(
                color: Colors.white,
                width: 1,
            ),
          ),
        ),
      ),
    );
  }
}
