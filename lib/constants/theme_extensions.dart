import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

abstract class Fonts {
  static String get juraBold => 'Jura-Bold';
  static String get juraSemiBold => 'Jura-semibold';
  static String get jura => 'Jura-regular';
  static String get juraMedium => 'Jura-medium';
  static String get juraLight => 'Jura-light';
}

class AppColors {
  static const background = Color(0xff141414);
  static const onSurfaceBlack = Color(0xff262626);
  static const defaultWhite = Color(0xffffffff);
  static const secondaryWhite = Color(0xffD9D9D9);
  static const electricGreen = Color(0xff24F07D);
  static const headlightBlue = Color(0xff1EBAB9);
  static const featureYellow = Color(0xffFFB700);
  static const priorityRed = Color(0xffF63837);
}

class TextStyles {
  //Example
  static TextStyle get juraBold =>
      TextStyle(fontFamily: Fonts.juraBold, fontWeight: FontWeight.w700);
  static TextStyle get juraSemiBold =>
      TextStyle(fontFamily: Fonts.juraSemiBold, fontWeight: FontWeight.w600);
  static TextStyle get juraMedium =>
      TextStyle(fontFamily: Fonts.juraMedium, fontWeight: FontWeight.w500);
  static TextStyle get jura =>
      TextStyle(fontFamily: Fonts.jura, fontWeight: FontWeight.w400);
  static TextStyle get juraLight =>
      TextStyle(fontFamily: Fonts.juraLight, fontWeight: FontWeight.w300);
}

extension TextStyleHelpers on TextStyle {
  TextStyle get backgroundBlack => copyWith(color: AppColors.background);
  TextStyle get onSurfaceBlack => copyWith(color: AppColors.onSurfaceBlack);
  TextStyle get defaultWhite => copyWith(color: AppColors.defaultWhite);
  TextStyle get secondaryWhite => copyWith(color: AppColors.secondaryWhite);
  TextStyle get electricGreen => copyWith(color: AppColors.electricGreen);
  TextStyle get headlightBlue => copyWith(color: AppColors.headlightBlue);
  TextStyle get featureYellow => copyWith(color: AppColors.featureYellow);
  TextStyle get priorityRed => copyWith(color: AppColors.priorityRed);
}
