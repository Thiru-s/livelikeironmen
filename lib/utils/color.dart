import 'package:flutter/material.dart';

/*LinearGradient appGradientColor = const LinearGradient(
  colors: [Color(0xffFF0235), Color(0xffFF02A0)],
);*/

LinearGradient appGradientColor =  const LinearGradient(
  colors: [Color(0xffFF0134), Color(0xffFF0184)],
);
LinearGradient buttonBorderGradientColor = const LinearGradient(
  colors: [Color(0xffFF0134), Color(0xffFF01D3)],
);
LinearGradient appGradientWhiteColor = const LinearGradient(
  colors: [AppColors.whiteColor, AppColors.whiteColor],
);
LinearGradient appGradientGreyColor = const LinearGradient(
  colors: [Color(0xff9A9A9A), Color(0xff9A9A9A)],
);

class AppColors {
  ///100% — FF
  /// 95% — F2
  /// 90% — E6
  /// 85% — D9
  /// 80% — CC
  /// 75% — BF
  /// 70% — B3
  /// 65% — A6
  /// 60% — 99
  /// 55% — 8C
  /// 50% — 80
  /// 45% — 73
  /// 40% — 66
  /// 35% — 59
  /// 30% — 4D
  /// 25% — 40
  /// 20% — 33
  /// 15% — 26
  /// 10% — 1A
  /// 5% — 0D
  /// 0% — 00

  static const bgColor = Color(0xff333333);
  static const greenButtonColor = Color(0xff009966);
  static const blueButtonColor = Color(0xff4579BD);
  static const blackColor = Color(0xFF000000);
  static const whiteColor = Color(0xFFFFFFFF);
  static const dividerColor = Color(0xFFD9D9D9);
  static const validationColor = Color(0xFF7A1E0B);

  static const appGreenColor =  Color(0xFF427F8D);
  static const greyColor =  Color(0xFF757575);


  static Color dividerColorOpacity = const Color(0xFFD9D9D9).withOpacity(0.3);
  // static const linkColor = Color(0xff6AB8FF);
  static const linkColor = Color(0xffCCCCCC);
  // static const linkUnderlineColor = Color(0xff6AB8FF);
  static const linkUnderlineColor = Color(0xffCCCCCC);
}
