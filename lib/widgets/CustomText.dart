import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {

  @required
  final String text;
  final double? minFontSize;
  final String? fontFamily;
  final double? fontSize;
  final Color? color;
  final TextAlign? align;
  final FontWeight? fontWeight;
  final double? letterSpace;
  final Locale? locale;
  final TextOverflow? overflow;
  final Paint? foreground;
  final int? maxLine;
  final TextDecoration? lineThrough;

  const CustomText(
      {super.key,
        this.minFontSize,
        this.overflow,
        this.color,
        this.align,
        this.fontFamily,
        this.letterSpace,
        this.fontSize,
        this.fontWeight,
        this.locale,
        this.foreground,
        this.maxLine,
        required this.text,
        this.lineThrough});

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      overflow: overflow??TextOverflow.ellipsis,
      maxLines: maxLine??1,
      style: fontFamily == "audioWide"
          ? GoogleFonts.audiowide(
        letterSpacing: letterSpace,
        foreground: foreground,
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
        decoration: lineThrough,
      )
          : GoogleFonts.roboto(
        letterSpacing: letterSpace,
        foreground: foreground,
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
        decoration: lineThrough,
      ),
      textAlign: align,
    );
  }
}
