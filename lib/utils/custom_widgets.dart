import 'package:cached_network_image/cached_network_image.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/constants.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';

Widget customImageAsset({
  required String imagePath,
  double height = 50,
  double width = 50,
  BoxFit fit = BoxFit.scaleDown,
  Color? color,
}) {
  return Image.asset(imagePath,
      height: height, width: width, fit: fit, color: color);
}

// Common Button
Widget blueButton({
  required BuildContext context,
  required String labelText,
  VoidCallback? onTap,
  double height = 35.0,
  double? width = double.infinity,
  double fontSize = 14,
  FontWeight fontWeight = FontWeight.w600, //FontWeight.w400
  Color buttonColor = AppColors.greenButtonColor,
  Color textColor = const Color(0xffFFFFFF),
  bool isLoading = false,
  double borderRadiusValue = 5.0,
  Widget? imageWidget,
}) {
  return MyInkWell(
    onTap: () async {
      if (onTap != null) onTap();
    },
    child: Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: const Color(0xff4579BD),
        border: Border.all(
            color: Colors.grey.withOpacity(0.3),
            width: 0.1,
            style: BorderStyle.solid), //Border.all
        borderRadius: BorderRadius.all(Radius.circular(borderRadiusValue)),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withOpacity(0.15), // Specify color and opacity
            spreadRadius: 0,
            blurRadius: 1,
            offset: const Offset(0, 2.5), // Offset for bottom shadow
          ),
          BoxShadow(
            color: AppColors.blackColor.withOpacity(0.15), // Specify color and opacity
            spreadRadius: 2,
            blurRadius: 3,
            offset: const Offset(1, 2.5), // Offset for bottom shadow
          ),
        ],
      ),
      child: Center(
        child: isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                    color: CupertinoColors.white, strokeWidth: 2.5),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (imageWidget != null) ...[
                    imageWidget,
                    const SizedBox(width: 8),
                  ],
                  smallText12(context, labelText,
                      fontSize: fontSize,
                      fontWeight: fontWeight,
                      maxLines: 1,
                      textColor: textColor),
                ],
              ),
      ),
    ),
  );
}

// common Dialog
Widget shadowButton({
  required BuildContext context,
  required String title,
  double fontSize = 20,
  Widget? childWidget,
  double? height = 50,
  double? width = 180,
  FontWeight fontWeight = FontWeight.w600,
  Color textColor = const Color(0xff7D7D7D),
  Color boxShadowColor = AppColors.blackColor,
  TextAlign textAlign = TextAlign.start,
  EdgeInsetsGeometry padding = const EdgeInsets.only(left: 32, right: 32),
  Widget? imageWidget,
  bool isLoading = false,
  VoidCallback? onTap,
}) {
  return MyInkWell(
    onTap: () async {
      if (onTap != null) onTap();
    },
    child: Container(
      //padding: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 4),
      height: height,
      width: width,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25), // Drop shadow color
            spreadRadius: 0,
            blurRadius: 4,
            offset: const Offset(0, 2), // Drop shadow position
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.25), // Inner shadow color
            spreadRadius: -1.0,
            blurRadius: 4,
            offset: const Offset(0, 2), // Inner shadow position
          ),
        ],
      ),
      child: Center(
        child:  isLoading
            ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: CupertinoColors.systemRed, strokeWidth: 3),)
            :largeText16(context, title,
            fontSize: fontSize,
            fontWeight: fontWeight,
            textColor: textColor,
            textAlign: textAlign),
      ),
    ),
  );
}

// common Dialog
Widget shadowButton1({
  required BuildContext context,
  required String title,
  double fontSize = 14,
  Widget? childWidget,
  double? height,
  FontWeight fontWeight = FontWeight.w600,
  Color textColor = const Color(0xffA5A5A5),
  Color boxShadowColor = AppColors.blackColor,
  TextAlign textAlign = TextAlign.start,
  LinearGradient optionGradient = const LinearGradient(
    colors: [
      AppColors.whiteColor,
      AppColors.whiteColor
    ], // Default gradient colors
  ),
  EdgeInsetsGeometry padding =
      const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
  Widget? imageWidget,
}) {
  return Container(
    //padding: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 4),
    height: height,
    padding: padding,
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(
          color: Colors.grey.withOpacity(0.3),
          width: 0.1,
          style: BorderStyle.solid), //Border.all
      borderRadius: const BorderRadius.all(Radius.circular(30)),
      gradient: optionGradient,
      boxShadow: [
        BoxShadow(
          // color: const Color(0xFFFF0235).withOpacity(0.25), // Specify color and opacity
          color: boxShadowColor.withOpacity(0.25), // Specify color and opacity
          spreadRadius: 0,
          blurRadius: 4,
          offset: const Offset(0, 3.5), // Offset for bottom shadow
        ),
      ],
    ),
    child: Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (imageWidget != null) ...[
            imageWidget,
            const SizedBox(width: 8),
          ],
          largeText16(context, title,
              fontSize: fontSize,
              fontWeight: fontWeight,
              textColor: textColor,
              textAlign: textAlign),
        ],
      ),
    ),
  );
}

// Common Button
Widget commonButton({
  required BuildContext context,
  required String labelText,
  VoidCallback? onTap,
  double height = 50.0,
  double? width = double.infinity,
  double fontSize = 20,
  FontWeight fontWeight = FontWeight.w600, //FontWeight.w400
  Color buttonColor = AppColors.whiteColor,
  Color textColor = const Color(0xff7D7D7D),
  Color loaderColor =  Colors.red,
  bool isLoading = false,
  double borderRadius = 25,
}) {
  return MyInkWell(
    onTap: () async {
      if (onTap != null) onTap();
    },
    child: Container(
      height: height,
      width: width,
      /* decoration: BoxDecoration(
       color: buttonColor,
        borderRadius: const BorderRadius.all(Radius.circular(25)),
      ),*/
      decoration: BoxDecoration(
        color: buttonColor,
        border: Border.all(
            color: Colors.grey.withOpacity(0.3),
            width: 0.1,
            style: BorderStyle.solid), //Border.all
        borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor
                .withOpacity(0.15), // Specify color and opacity
            spreadRadius: 0,
            blurRadius: 1,
            offset: const Offset(0, 1.5), // Offset for bottom shadow
          ),
          BoxShadow(
            color: AppColors.blackColor
                .withOpacity(0.15), // Specify color and opacity
            spreadRadius: 2,
            blurRadius: 2,
            offset: const Offset(1, 1.5), // Offset for bottom shadow
          ),
        ],
      ),
      child: Center(
        child: isLoading
            ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: CupertinoColors.systemRed, strokeWidth: 3),)
            : largeText16(context, labelText,
                fontSize: fontSize,
                fontWeight: fontWeight,
                maxLines: 1,
                textColor: textColor),
      ),
    ),
  );
}

// Common Button
Widget gradientButton({
  required BuildContext context,
  required String labelText,
  VoidCallback? onTap,
  double height = 50.0,
  double? width = double.infinity,
  double fontSize = 16,
  FontWeight fontWeight = FontWeight.w600, //FontWeight.w400
  Color textColor = AppColors.whiteColor,
  bool isLoading = false,
  double borderRadiusValue = 25.0,
  LinearGradient customGradient = const LinearGradient(
    colors: [
      Color(0xff525252),
      Color(0xffB8B8B8),
    ], // Default gradient colors
  ),
}) {
  return MyInkWell(
      onTap: () async {
        if (onTap != null) onTap();
      },
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          gradient: customGradient,
          borderRadius: BorderRadius.all(Radius.circular(borderRadiusValue)),
          boxShadow: [
            BoxShadow(
              color: Colors.black
                  .withOpacity(0.15), // Drop shadow with 25% opacity
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(
                  0, 3), // Adjust as necessary for shadow direction
            ),
            BoxShadow(
              color: Colors.black
                  .withOpacity(0.15), // Drop shadow with 25% opacity
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(
                  0, 2), // Adjust as necessary for shadow direction
            ),
          ],
        ),
        child: Center(
          child:  isLoading
              ? const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
                color: CupertinoColors.systemRed, strokeWidth: 3),
          )
              :Text(
            labelText,
            style: TextStyle(
                fontSize: fontSize,
                fontFamily: "Roboto",
                fontWeight: FontWeight.w600,
                color: textColor),
          ),
        ),
      ));
}

Widget customTextField({
  required String hintText,
  required TextEditingController controller,
  bool obscureText = false, // Add this parameter
  TextCapitalization textCapitalization = TextCapitalization.none,
  Widget? prefixIcon,
  Widget? suffixIcon,
  double? height,
  TextInputType? keyboardType,
  bool readOnly = false,
  double hintFontSize = 16,
  FontWeight hintFontWeight = FontWeight.w400, //FontWeight.normal
  Color hintFontColor = AppColors.whiteColor,
  Color boxShadowColor = const Color(0xFF000000),
  double textFontSize = 16,
  FontWeight textFontWeight = FontWeight.w400, //FontWeight.normal
  Color textFontColor = AppColors.whiteColor,
  EdgeInsets? contentPadding = const EdgeInsets.only(left: 0, right: 0),
  TextAlign textAlign = TextAlign.start, // Add this parameter
  TextInputAction? textInputAction,
  VoidCallback? onTap,
  double borderRadiusValue = 1.0,
  void Function(String)? onChanged,
  int? maxLength,
  List<TextInputFormatter>? inputFormatters,
  bool isEnabled = true,
  VoidCallback? onEditingComplete, // Add this parameter
  FocusNode? focusNode, // Add this parameter
}) =>
    Container(
      height: height ?? 50,
      color: AppColors.bgColor,
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        readOnly: readOnly,
        maxLength: maxLength,
        inputFormatters: inputFormatters, // Pass inputFormatters here
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        cursorColor: Colors.white,
        style: GoogleFonts.roboto(
          fontWeight: textFontWeight,
          fontSize: textFontSize,
          color: textFontColor,
        ),
        onTap: onTap,
        onChanged: onChanged,
        enabled: isEnabled,
        decoration: InputDecoration(
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            //  contentPadding: contentPadding,
            hintText: hintText,
            hintStyle: GoogleFonts.roboto(
              fontWeight: hintFontWeight,
              fontSize: hintFontSize,
              color: hintFontColor,
            ),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.whiteColor),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.whiteColor),
            ),
            counterText: ""),
        textAlign: textAlign, // Set the text alignment
        textInputAction: textInputAction,
        onEditingComplete:
            onEditingComplete, // Set the onEditingComplete callback
        focusNode: focusNode, // Set the focusNode
      ),
    );

Widget customTextFieldWhite({
  required String hintText,
  required TextEditingController controller,
  bool obscureText = false, // Add this parameter
  TextCapitalization textCapitalization = TextCapitalization.none,
  Widget? prefixIcon,
  Widget? suffixIcon,
  double? height,
  TextInputType? keyboardType,
  bool readOnly = false,
  double hintFontSize = 16,
  FontWeight hintFontWeight = FontWeight.w400, //FontWeight.normal
  Color hintFontColor = AppColors.whiteColor,
  Color boxShadowColor = const Color(0xFF000000),
  double textFontSize = 16,
  FontWeight textFontWeight = FontWeight.w400, //FontWeight.normal
  Color textFontColor = AppColors.whiteColor,
  EdgeInsets? contentPadding = const EdgeInsets.only(left: 0, right: 0),
  TextAlign textAlign = TextAlign.start, // Add this parameter
  TextInputAction? textInputAction,
  VoidCallback? onTap,
  double borderRadiusValue = 1.0,
  void Function(String)? onChanged,
  int? maxLength,
  List<TextInputFormatter>? inputFormatters,
  bool isEnabled = true,
  VoidCallback? onEditingComplete, // Add this parameter
  FocusNode? focusNode,
  String? Function(String?)? validator,
// Add this parameter
}) =>
    Container(
      height: height ?? 50,
      color: AppColors.whiteColor,
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        readOnly: readOnly,
        maxLength: maxLength,
        inputFormatters: inputFormatters, // Pass inputFormatters here
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        cursorColor: Colors.grey,
        style: GoogleFonts.roboto(
          fontWeight: textFontWeight,
          fontSize: textFontSize,
          color: textFontColor,
        ),
        onTap: onTap,
        onChanged: onChanged,
        enabled: isEnabled,
        validator: validator,
        decoration: InputDecoration(
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            //  contentPadding: contentPadding,
            hintText: hintText,
            hintStyle: GoogleFonts.roboto(
              fontWeight: hintFontWeight,
              fontSize: hintFontSize,
              color: hintFontColor,
            ),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xff7D7D7D)),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xff7D7D7D)),
            ),
            counterText: ""),
        textAlign: textAlign, // Set the text alignment
        textInputAction: textInputAction,
        onEditingComplete:
            onEditingComplete, // Set the onEditingComplete callback
        focusNode: focusNode, // Set the focusNode
      ),
    );


Widget smallText12(
  BuildContext context,
  String msg, {
  double fontSize = 12,
  Color textColor = AppColors.whiteColor,
  TextAlign textAlign = TextAlign.start,
  FontWeight fontWeight = FontWeight.normal, //FontWeight.w400
  FontStyle fontStyle = FontStyle.normal,
  int? maxLines,
  double? lineHeight,
  TextOverflow? overflow,
  bool isUnderlined = false,
}) =>
    Text(
      msg,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      //  style:GoogleFonts.inter(fontWeight: fontWeight, fontSize: fontSize, color: localIsDarkMode?const Color(0xffFFFFFF):textColor,),
      style: Theme.of(context).textTheme.headlineSmall!.copyWith(
            fontFamily: AppConstants.fontFamily,
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: localIsDarkMode
                ? msg == 'Post'
                    ? textColor
                    : const Color(0xffFFFFFF)
                : textColor,
            height: lineHeight,
            decoration:
                isUnderlined ? TextDecoration.underline : TextDecoration.none,
          ),
    );

Widget customTextField1({
  required String hintText,
  required TextEditingController controller,
  bool obscureText = false, // Add this parameter
  TextCapitalization textCapitalization = TextCapitalization.words,
  Widget? prefixIcon,
  Widget? suffixIcon,
  double? height,
  TextInputType? keyboardType,
  bool readOnly = false,
  double hintFontSize = 16,
  FontWeight hintFontWeight = FontWeight.w400, //FontWeight.normal
  Color hintFontColor = AppColors.whiteColor,
  Color boxShadowColor = const Color(0xFF000000),
  double textFontSize = 16,
  FontWeight textFontWeight = FontWeight.w400, //FontWeight.normal
  Color textFontColor = AppColors.whiteColor,
  EdgeInsets? contentPadding = const EdgeInsets.only(left: 0, right: 0),
  TextAlign textAlign = TextAlign.start, // Add this parameter
  TextInputAction? textInputAction,
  VoidCallback? onTap,
  double borderRadiusValue = 1.0,
  void Function(String)? onChanged,
  int? maxLength,
  List<TextInputFormatter>? inputFormatters,
  bool isEnabled = true,
  VoidCallback? onEditingComplete, // Add this parameter
  FocusNode? focusNode, // Add this parameter
  String? Function(String?)? validator,
}) =>
    Container(
      height: height ?? 50,
      color: AppColors.bgColor,
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        readOnly: readOnly,
        maxLength: maxLength,
        inputFormatters: inputFormatters, // Pass inputFormatters here
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        cursorColor: Colors.white,
        style: GoogleFonts.roboto(
          fontWeight: textFontWeight,
          fontSize: textFontSize,
          color: textFontColor,
        ),
        validator: validator,
        onTap: onTap,
        onChanged: onChanged,
        enabled: isEnabled,
        decoration: InputDecoration(
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            //  contentPadding: contentPadding,
            hintText: hintText,
            hintStyle: GoogleFonts.roboto(
              fontWeight: hintFontWeight,
              fontSize: hintFontSize,
              color: hintFontColor,
            ),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.whiteColor),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.whiteColor),
            ),
            counterText: ""),
        textAlign: textAlign, // Set the text alignment
        textInputAction: textInputAction,
        onEditingComplete:
        onEditingComplete, // Set the onEditingComplete callback
        focusNode: focusNode, // Set the focusNode
      ),
    );


Widget mediumText14(
  BuildContext context,
  String msg, {
  double fontSize = 14,
  Color textColor = AppColors.whiteColor,
  TextAlign textAlign = TextAlign.start,
  FontWeight? fontWeight = FontWeight.w400, //FontWeight.w400
  FontStyle fontStyle = FontStyle.normal,
  int? maxLines,
  TextOverflow? overflow,
}) =>
    Text(
      msg,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.roboto(
        fontWeight: fontWeight,
        fontSize: fontSize,
        color: textColor,
      ),
      /*  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
          fontFamily: AppConstants.fontFamily,
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: localIsDarkMode?const Color(0xffFFFFFF):textColor),*/
    );

Widget largeText16(
  BuildContext context,
  String msg, {
  double fontSize = 16,
  Color textColor = AppColors.whiteColor,
  TextAlign textAlign = TextAlign.start,
  FontWeight fontWeight = FontWeight.w600, //FontWeight.w400
  FontStyle fontStyle = FontStyle.normal,
  int? maxLines,
  double? lineHeight,
  TextOverflow? overflow,
}) =>
    Text(
      msg,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.roboto(
        fontWeight: fontWeight,
        fontSize: fontSize,
        color: textColor,
      ),
      /*  style: Theme
          .of(context)
          .textTheme
          .headlineSmall!
          .copyWith(
          fontFamily: AppConstants.fontFamily,
          fontSize: fontSize,
          fontWeight: fontWeight,
          height: lineHeight,
          color:  localIsDarkMode?const Color(0xffFFFFFF):textColor),*/
    );

Widget largeTextInter16(
  BuildContext context,
  String msg, {
  double fontSize = 16,
  Color textColor = AppColors.whiteColor,
  TextAlign textAlign = TextAlign.start,
  FontWeight fontWeight = FontWeight.w600, //FontWeight.w400
  FontStyle fontStyle = FontStyle.normal,
  int? maxLines,
  double? lineHeight,
  TextOverflow? overflow,
}) =>
    Text(
      msg,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.inter(
        fontWeight: fontWeight,
        fontSize: fontSize,
        color: textColor,
      ),
      /*  style: Theme
          .of(context)
          .textTheme
          .headlineSmall!
          .copyWith(
          fontFamily: AppConstants.fontFamily,
          fontSize: fontSize,
          fontWeight: fontWeight,
          height: lineHeight,
          color:  localIsDarkMode?const Color(0xffFFFFFF):textColor),*/
    );

Future<bool> isConnected() async {
  final List<ConnectivityResult> connectivityResult =
      await (Connectivity().checkConnectivity());
  print('connectivityResult:${connectivityResult}');
  if (connectivityResult.contains(ConnectivityResult.mobile) ||
      connectivityResult.contains(ConnectivityResult.wifi)) {
    return true;
  } else {
    return false;
  }
  /*if (connectivityResult == ConnectivityResult.mobile || connectivityResult == ConnectivityResult.wifi) {
    return true; // Internet connection is available
  } else {
    return false; // No internet connection
  }*/
}

class MyInkWell extends StatelessWidget {
  final Widget child;
  final Future<void> Function() onTap;
  final String notConnectedMessage;

  const MyInkWell({
    Key? key,
    required this.child,
    required this.onTap,
    this.notConnectedMessage = notConnected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        FocusScope.of(context).requestFocus(FocusNode());
        if (await isConnected()) {
          onTap();
        } else {
          UiHelper.toastMessage(notConnectedMessage);
        }
      },
      child: child,
    );
  }
}

// Common Button
Widget welcomeCard({
  required BuildContext context,
  required String label,
  required Widget customImageAsset,
  VoidCallback? onTap,
  EdgeInsetsGeometry padding =
      const EdgeInsets.only(left: 16.0, right: 16, top: 32, bottom: 32),
  FontWeight fontWeight = FontWeight.w600, //FontWeight.w400
  Color shadowColor =
      const Color(0x99000000), // 0x99000000 is 60% opacity black
  double? elevation = 6.5,
  double borderRadius = 10.0,
  Color cardColor = const Color(0xff8E8E8E),
  Color textColor = const Color(0xffFFFFFF),
  bool isLoading = false,
  Widget? imageWidget,
}) {
  return MyInkWell(
    onTap: () async {
      if (onTap != null) onTap();
    },
    child: Card(
      color: cardColor,
      shadowColor: shadowColor,
      elevation: elevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          //  color: const Color(0xff8E8E8E).withOpacity(0.4),
          color: const Color(0xff8E8E8E),
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.25),
              spreadRadius: 0,
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        //   padding: padding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                UiHelper.horizontalSpace(width: 12),
                Expanded(flex: 3, child: customImageAsset),
                UiHelper.horizontalSpace(width: 12),
                Expanded(
                    flex: 6,
                    child: largeTextInter16(
                        context,
                        label,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                    ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}



const String termsCondition = "Terms And Conditions";
const String privacyPolicy = "Privacy Policy";
const String aboutUs = "About Us";

PreferredSizeWidget commonAppBar({
  required BuildContext context,
  required String data,
  List<Widget>? actions,
}) {
  return PreferredSize(
    preferredSize: const Size.fromHeight(60),
    child: AppBar(
      backgroundColor: AppColors.bgColor,
      title: largeTextInter16(context, data,
          fontSize: 19, fontWeight: FontWeight.w600),
      centerTitle: true,
      leading: GestureDetector(
        onTap: () {
          Navigator.of(context).pop();
        },
        child: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: Image.asset(
            "assets/images/back.png",
            height: 34,
            width: 34,
          ),
        ),
      ),
      actions: actions,
    ),
  );
}

Widget commonText({
  required String data,
  required double fontSize,
  required FontWeight fontWeight,
  required String fontFamily,
  required Color color,
}) {
  return Text(
    data,
    style: TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontFamily: fontFamily,
      color: color,
    ),
  );
}

class CustomDialog extends StatelessWidget {
  const CustomDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      alignment: Alignment.centerRight,
      elevation: 0,
      contentPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.symmetric(horizontal: 0),
      backgroundColor: Colors.transparent,
      content: Stack(
        children: <Widget>[
          Positioned(
            top: MediaQuery.of(context).size.height / 7,
            child: Padding(
              padding: const EdgeInsets.only(
                left: 20,
                right: 80,
              ),
              child: Container(
                height: MediaQuery.of(context).size.height / 7.5,
                width: 168,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/editblack.png",
                            height: 14,
                            width: 14,
                          ),
                          SizedBox(
                            width: 12,
                          ),
                          commonText(
                            data: "Edit Prayer",
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            fontFamily: "Roboto",
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    DottedLine(
                      dashColor: Color(0xFFB7B7B7),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/deleteblack.png",
                            height: 14,
                            width: 14,
                          ),
                          SizedBox(
                            width: 12,
                          ),
                          commonText(
                            data: "Delete Prayer",
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            fontFamily: "Roboto",
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


///urvi code-----

showToast({
  BuildContext? context,
  required String message,
  Toast? toastLength = Toast.LENGTH_LONG}) {
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      backgroundColor: Colors.black,
      textColor: Colors.white
  );
}

Widget cachedImageWidget({
  required String image,
  double height = 65.0,
  double? width = 65.0,
  double borderRadiusValue = 10.0, // Default value for borderRadius
  BoxFit fit = BoxFit.cover,
  String errorImage =  "assets/images/profile.png"
}) {
  return CachedNetworkImage(
    imageUrl: image.isNotEmpty ? image : "",
    imageBuilder: (context, imageProvider) => Container(
      height: height,width: width,
      decoration: BoxDecoration(
        // shape: BoxShape.circle,
        // borderRadius: BorderRadius.circular(borderRadiusValue),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(borderRadiusValue),
          topRight: Radius.circular(borderRadiusValue),
        ),
        image: DecorationImage(image: imageProvider, fit: fit),
      ),
    ),
    placeholder: (context, url) => SizedBox(
      height: height,width: width,
      child: const Center(
        child: CupertinoActivityIndicator(
          color: Color(0xffFF0134),),
      ),
    ),
    errorWidget: (context, url, error) => Image.asset(errorImage, height: height,width: width,),
  );
}

Widget cachedImageFullHeight({
  required String image,
  double borderRadiusValue = 11.0, // Default value for borderRadius
  BoxFit fit = BoxFit.cover, // Default value for fit
  String errorImage =  "assets/images/profile.png"
}) {
  return CachedNetworkImage(
    imageUrl: image,
    fit: fit,
    width: double.infinity,
    placeholder: (context, url) => const SizedBox(
      child: Center(
        child: CupertinoActivityIndicator(
          color: Color(0xffFF0134),),
      ),
    ),
    errorWidget: (context, url, error) => Image.asset(errorImage,),
  );
}


loader(BuildContext context) {
  Loader.show(context,
      isSafeAreaOverlay: false,
      isAppbarOverlay: true,
      isBottomBarOverlay: true,
      progressIndicator: const CircularProgressIndicator(color: Color(0xffFF0235),),
      themeData: Theme.of(context).copyWith(
          colorScheme:
          ColorScheme.fromSwatch().copyWith(secondary: Colors.black38)),
      overlayColor: Colors.black38);
}

Widget commentProfileImageWidget({
  required String image,
  double? height = 50.0,
  double? width = 50.0,
  double borderRadiusValue = 10.0, // Default value for borderRadius
  BoxFit fit = BoxFit.cover,
  String errorImage =  "assets/images/profile.png"
}) {
  return CachedNetworkImage(
    imageUrl: image.isNotEmpty ? image : "",
    imageBuilder: (context, imageProvider) => Container(
      height: height,width: width,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // borderRadius: BorderRadius.circular(borderRadiusValue),
        // borderRadius: BorderRadius.only(
        //   topLeft: Radius.circular(borderRadiusValue),
        //   topRight: Radius.circular(borderRadiusValue),
        // ),
        image: DecorationImage(image: imageProvider, fit: fit),
      ),
    ),
    placeholder: (context, url) => SizedBox(
      height: height,width: width,
      child: const Center(
        child: CupertinoActivityIndicator(
          color: Color(0xffFF0134),),
      ),
    ),
    errorWidget: (context, url, error) => Image.asset(errorImage, height: height,width: width,),
  );
}


String addHttpIfNeeded(String url) {
  if (!url.startsWith('http://') && !url.startsWith('https://')) {
    return 'http://$url';
  }
  return url;
}