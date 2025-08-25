
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';




class UiHelper {
  ///https://api.flutter.dev/flutter/material/TextTheme-class.html
  ///Flutter default text size
  ///   NAME	         SIZE	    WEIGHT	    SPACING     DEPRECATED NAME
  ///   displayLarge	 96.0	     light	    -1.5         headline1
  ///   displayMedium	 60.0	     light	    -0.5         headline2
  ///   displaySmall   48.0	     regular	   0.0         headline3
  ///   headlineMedium 34.0	     regular	   0.25        headline4
  ///   headlineSmall	 24.0	     regular	   0.0         headline5
  ///   titleLarge	   20.0	     medium	     0.15        headline6
  ///   titleMedium	   16.0	     regular	   0.15        subtitle1
  ///   titleSmall	   14.0	     medium	     0.1         subtitle2
  ///   bodyLarge	     16.0	     regular	   0.5	       (bodyText1)
  ///   bodyMedium     14.0	     regular	   0.25	       (bodyText2)
  ///   labelLarge	   14.0	     medium	     1.25        (button)  (Used for text on ElevatedButton, TextButton and OutlinedButton.)
  ///   bodySmall	     12.0	     regular     0.4         (caption)
  ///   labelSmall	   10.0	     regular     1.5          overline



  static Text headingSmallText(BuildContext context, String msg,
      {double fontSize = 28,
        Color color = AppColors.blackColor,
        FontWeight fontWeight = FontWeight.w500,
        TextAlign textAlign = TextAlign.start}) =>
      Text(
        msg,
        textAlign: textAlign,
        style: Theme
            .of(context)
            .textTheme
            .headlineSmall!
            .copyWith(
            fontFamily: AppConstants.fontFamily,
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: color),
      );

  static Text titleLargeText(BuildContext context, String msg,
      {double fontSize = 20,
        Color color = AppColors.blackColor,
        FontWeight fontWeight = FontWeight.w500,
        TextAlign textAlign = TextAlign.start}) =>
      Text(
        msg,
        textAlign: textAlign,
        style: Theme
            .of(context)
            .textTheme
            .titleLarge!
            .copyWith(
            fontFamily: AppConstants.fontFamily,
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: color),
      );

  static Text titleMediumText(BuildContext context, String msg,
      {double fontSize = 16,
        Color color = AppColors.blackColor,
        FontWeight fontWeight = FontWeight.normal,
        TextAlign textAlign = TextAlign.start}) =>
      Text(
        msg,
        textAlign: textAlign,
        style: Theme
            .of(context)
            .textTheme
            .titleMedium!
            .copyWith(
            fontFamily: AppConstants.fontFamily,
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: color),
      );

  static Text bodyTextMedium(BuildContext context, String msg,
      {double fontSize = 14,
        Color color = AppColors.blackColor,
        FontWeight fontWeight = FontWeight.normal,
        TextAlign textAlign = TextAlign.start}) =>
      Text(
        msg,
        textAlign: textAlign,
        style: Theme
            .of(context)
            .textTheme
            .bodyMedium!
            .copyWith(
            fontFamily: AppConstants.fontFamily,
            fontSize: fontSize,
            color: color,
            fontWeight: fontWeight),
      );

  static Text bodySmallText(BuildContext context, String msg,
      {double fontSize = 12,
        Color color = AppColors.blackColor,
        TextAlign textAlign = TextAlign.start,
        FontWeight fontWeight = FontWeight.normal,
        FontStyle fontStyle = FontStyle.normal}) =>
      Text(
        msg,
        textAlign: textAlign,
        style: Theme
            .of(context)
            .textTheme
            .bodySmall!
            .copyWith(
            fontFamily: AppConstants.fontFamily,
            fontSize: fontSize,
            color: color,
            fontWeight: fontWeight,
            fontStyle: fontStyle),
      );

  static Text overLineText(BuildContext context, String msg,
      {double fontSize = 10,
        Color color = AppColors.blackColor,
        TextAlign textAlign = TextAlign.start,
        FontWeight fontWeight = FontWeight.normal}) =>
      Text(
        msg,
        textAlign: textAlign,
        style: Theme
            .of(context)
            .textTheme
            .labelSmall!
            .copyWith(
            fontFamily: AppConstants.fontFamily,
            fontSize: fontSize,
            color: color,
            letterSpacing: 0),
      );

  static snackBarMessage(BuildContext context, String msg,
      {TextAlign textAlign = TextAlign.left}) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
            msg,
            textAlign: textAlign,
          )));



  static Widget verticalSpace({double height = 16}) =>
      SizedBox(
        height: height,
      );

  static Widget horizontalSpace({double width = 8}) =>
      SizedBox(
        width: width,
      );

  static Widget divider({Color color = AppColors.dividerColor}) =>
      Divider(
        color: color,
      );
  static toastMessage(String msg,
      {ToastGravity? toastGravity = ToastGravity.BOTTOM,
        Toast toastLength = Toast.LENGTH_SHORT}) {
    Fluttertoast.cancel(); // Cancel any existing toast first
    Fluttertoast.showToast(
      msg: msg,
      toastLength: toastLength,
      gravity: toastGravity ?? ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      textColor: Colors.white,
      // backgroundColor: Colors.red,
      // backgroundColor: const Color(0xffFF0235),
      fontSize: 16.0,
    );
  }
  static toastMessage1(BuildContext context,String msg,
      {ToastGravity? toastGravity = ToastGravity.BOTTOM,
        Toast toastLength = Toast.LENGTH_SHORT}) {
    Fluttertoast.cancel(); // Cancel any existing toast first
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    final gravity = isKeyboardOpen ? ToastGravity.CENTER : ToastGravity.BOTTOM;
    Fluttertoast.showToast(
      msg: msg,
      toastLength: toastLength,
      gravity: gravity,
      timeInSecForIosWeb: 1,
      textColor: Colors.white,
      // backgroundColor: Colors.red,
      // backgroundColor: const Color(0xffFF0235),
      fontSize: 16.0,
    );
  }


  /* static toastMessage(String msg,
      {ToastGravity? toastGravity = ToastGravity.BOTTOM,
        Toast toastLength = Toast.LENGTH_SHORT}) =>
      Fluttertoast.showToast(
        msg: msg,
        toastLength: toastLength,
        gravity: toastGravity ?? ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        textColor: Colors.white,
        // backgroundColor: Colors.red,
      //  backgroundColor: const Color(0xffFF0235),
        fontSize: 16.0,
      );*/

  static videoTitleDecoration() =>
      const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black,
              Colors.black54,
              Colors.black26,
              Colors.transparent,
            ],
          ));

  static videoTitleDecorationTopicScreen() =>
      const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black26,
              Colors.black12,
              Colors.transparent,
              Colors.transparent,
            ],
          ));

  static Widget greenButton(context,
      {required String text,
        void Function()? onPressed,
        bool isFullWidth = false,
        double fontSize = 18,
        double height = 50,
        double borderRadius = 15,
        bool isLoading = false}) =>
      InkWell(
        onTap: onPressed,
        child: Container(
          alignment: Alignment.center,
          width: isFullWidth ? double.maxFinite : 286,
          height: height,
          decoration: BoxDecoration(
              color: AppColors.greenButtonColor,
              borderRadius: BorderRadius.all(Radius.circular(borderRadius))),
          child: Center(
            child: isLoading
                ? const CircularProgressIndicator(
              color: AppColors.whiteColor,
            )
                : Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w500,
                  color: AppColors.whiteColor),
            ),
          ),
        ),
      );

  static Widget button(context,
      {required String text,
        void Function()? onPressed,
        bool isFullWidth = false,
        double fontSize = 18,
        double height = 50,
        double borderRadius = 15,
        Color color = AppColors.greenButtonColor,
        Color textColor = AppColors.whiteColor,
        bool isLoading = false}) =>
      InkWell(
        onTap: onPressed,
        child: Container(
          alignment: Alignment.center,
          width: isFullWidth ? double.maxFinite : 286,
          height: height,
          decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.all(Radius.circular(borderRadius))),
          child: Center(
            child: isLoading
                ? const CircularProgressIndicator(
              color: AppColors.whiteColor,
            )
                : Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w500,
                  color: textColor),
            ),
          ),
        ),
      );

  static Widget blueButton(context,
      {required String text, void Function()? onPressed}) =>
      InkWell(
        onTap: onPressed,
        child: Container(
          alignment: Alignment.center,
          width: 286,
          height: 50,
          decoration: const BoxDecoration(
              color: AppColors.greenButtonColor,
              borderRadius: BorderRadius.all(Radius.circular(15))),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.whiteColor),
          ),
        ),
      );

  static greyButton(context,
      {required String text,
        void Function()? onPressed,
        bool isFullWidth = false,
        double fontSize = 18,
        double height = 50,
        Color color = AppColors.greenButtonColor,
        Color textColor = AppColors.blackColor,
        double borderRadius = 15}) =>
      InkWell(
        onTap: onPressed,
        child: Container(
          alignment: Alignment.center,
          width: isFullWidth ? double.maxFinite : 286,
          height: height,
          decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.all(Radius.circular(borderRadius))),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
                color: textColor),
          ),
        ),
      );

  static setLabelFloatingBehaviour() => FloatingLabelBehavior.always;

  // static appBarWidget(BuildContext context,
  //     {void Function()? onPressed,
  //       String title = "",
  //       Color backgroundColor = Colors.transparent,
  //       Color titleTextColor = AppColors.whiteColor,
  //       double titleFontSize = 18}) =>
  //     AppBar(
  //       automaticallyImplyLeading: false,
  //       elevation: 0,
  //       titleSpacing: 0,
  //       toolbarHeight: AppBar().preferredSize.height,
  //       backgroundColor: backgroundColor,
  //       centerTitle: true,
  //       title: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         mainAxisSize: MainAxisSize.max,
  //         children: [
  //           InkWell(
  //             onTap: onPressed,
  //             child: Container(
  //               height: 31,
  //               width: 58,
  //               margin: const EdgeInsets.only(left: 16),
  //               alignment: Alignment.centerLeft,
  //               decoration: BoxDecoration(
  //                   borderRadius: BorderRadius.circular(10),
  //                   color: AppColors.greyColorFF),
  //               child: Padding(
  //                 padding: const EdgeInsets.only(right: 3.0, top: 3, bottom: 3),
  //                 child: Row(
  //                   children: [
  //                     Image.asset(
  //                       ImagePath.onlyFansLogoImg,
  //                       width: 20,
  //                       height: 24,
  //                     ),
  //                     UiHelper.bodyTextMedium(context, Strings.back,
  //                         fontWeight: FontWeight.w500,
  //                         color: AppColors.blackColor39)
  //                     // const Text(
  //                     //   Strings.back,
  //                     //   style: TextStyle(color: AppColors.blackColor39),
  //                     // ),
  //                   ],
  //                 ),
  //               ),
  //             ),
  //           ),
  //           // Spacer(),
  //           Align(
  //             alignment: Alignment.centerRight,
  //             child: Text(
  //               title,
  //               textAlign: TextAlign.center,
  //               style: TextStyle(
  //                   fontSize: titleFontSize,
  //                   fontWeight: FontWeight.w500,
  //                   color: titleTextColor),
  //             ),
  //           ),
  //           Container(
  //             width: 77,
  //           ),
  //           // Container()
  //         ],
  //       ),
  //     );

  static textFieldInputDecoration(BuildContext context,
      {String labelText = "",
        hintText = "",
        String prefixIconPath = "",
        String prefixText = ""}) =>
      InputDecoration(
        counterText: "",
        prefixIcon: prefixIconPath.isNotEmpty
            ? Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Image.asset(prefixIconPath),
        )
            : Container(),
        labelText: labelText,
        floatingLabelBehavior: UiHelper.setLabelFloatingBehaviour(),
        labelStyle: const TextStyle(
          fontWeight: FontWeight.w400,
          color: AppColors.whiteColor,
        ),
        filled: true,
        fillColor: AppColors.greenButtonColor,
        contentPadding: const EdgeInsets.only(
          top: 14.0,
          bottom: 12.0,
          left: 14.0,
          right: 14.0,
        ),
        border: UnderlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide.none,
        ),
        hintText: hintText,
        prefixText: prefixText,
        prefixStyle: const TextStyle(
          // fontWeight: FontWeight.w600,
            color: AppColors.whiteColor,
            fontSize: 16),
        hintStyle: const TextStyle(color: AppColors.greenButtonColor, fontSize: 16),
      );

  static textFieldStyle() =>
      const TextStyle(
        // fontWeight: FontWeight.w600,
          fontFamily: AppConstants.fontFamily,
          color: AppColors.whiteColor,
          fontSize: 16);

  static circularImage(BuildContext context,
      {Color color = AppColors.whiteColor,
        double radius = 25,
        String imagePath = ""}) =>
      Container(
        width: radius * 2,
        height: radius * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          image: DecorationImage(
              image: Image
                  .asset(
                imagePath,
                fit: BoxFit.cover,
              )
                  .image,
              fit: BoxFit.cover),
        ),
      );

  static textFieldInputDecoration2(BuildContext context,
      {String hintText = "",
        Color fillColor = AppColors.greenButtonColor,
        Color hintColor = AppColors.greenButtonColor}) =>
      InputDecoration(
        counterText: "",
        floatingLabelBehavior: UiHelper.setLabelFloatingBehaviour(),
        labelStyle: const TextStyle(
          fontWeight: FontWeight.w400,
          color: AppColors.whiteColor,
        ),
        filled: true,
        fillColor: fillColor,
        contentPadding: const EdgeInsets.only(
          top: 16.0,
          bottom: 16.0,
          left: 10.0,
          right: 14.0,
        ),
        border: UnderlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide.none,
        ),
        hintText: hintText,
        hintStyle: TextStyle(color: hintColor, fontSize: 14),
      );

  static textFieldStyle2({Color color = AppColors.blackColor}) =>
      TextStyle(
        // fontWeight: FontWeight.w600,
          color: color,
          fontSize: 14);

  static showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        elevation: 100,
        backgroundColor: const Color(0xFF9096A0),
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)))));
  }

  // static Widget getParkingImageWidget(String image) {
  //   String imageUrl = "";
  //
  //   if (image != null && image.isNotEmpty) {
  //     imageUrl = image;
  //   }
  //   return CachedNetworkImage(
  //     imageUrl: imageUrl.isNotEmpty ? imageUrl : "",
  //     imageBuilder: (context, imageProvider) => Container(
  //       width: 115.0,
  //       height: 148.0,
  //       decoration: BoxDecoration(
  //         borderRadius: BorderRadius.circular(11),
  //         image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
  //       ),
  //     ),
  //     placeholder: (context, url) => Image.asset(
  //       ImagePath.dummyParkingImage,
  //     ),
  //     errorWidget: (context, url, error) => Image.asset(
  //       ImagePath.dummyParkingImage,
  //       width: 115.0,
  //       height: 148.0,
  //     ),
  //   );
  // }

  static Widget imageAssetWidget(BuildContext context,
      {required String imagePath, double width = 20, double height = 20}) =>
      Image.asset(
        imagePath,
        width: width,
        height:height,
      );

  static bottomSheet(BuildContext context, {required Widget child}) =>
      showModalBottomSheet(
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
          useRootNavigator:true,
          context: context, builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top:70),
              decoration: const BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(25),topRight: Radius.circular(100))
              ),
              child: child,
            ),
          ],
        );
      });

  static appBarWidget2(BuildContext context,
      {void Function()? onPressed,
        String title = "",
        Color backgroundColor = Colors.transparent,
        Color titleTextColor = AppColors.whiteColor,
        double toolBarHeight = 69,
        double titleFontSize = 18,
        bool isBackButtonAvailable= false,
        Widget? child,
      }) =>
      AppBar(
        automaticallyImplyLeading: isBackButtonAvailable,
        leading: isBackButtonAvailable?IconButton(
          icon: const Icon(Icons.arrow_back,color:AppColors.whiteColor), // Replace with your custom back icon
          onPressed: () {
            Navigator.pop(context);
          },
        ):Container(),
        elevation: 0,
        titleSpacing: 0,
        leadingWidth: 60,
        toolbarHeight: toolBarHeight,///AppBar().preferredSize.height,
        // backgroundColor: backgroundColor,
        centerTitle: true,
        flexibleSpace: Container(
          decoration:  BoxDecoration(
            gradient: gradientColor(),
          ),
          child: child??Container(),
        ),
        // title: child??Container(),
      );


  static Gradient? gradientColor() =>const LinearGradient(colors: [
    AppColors.greenButtonColor,
    AppColors.greenButtonColor,
  ], begin: Alignment.topLeft, end: Alignment.bottomRight);

  //urvi--

  static const SIGNUP = "signup";
  static const FORGOT = "forgot";
  static const CHANGEPASSWORD = "changepassword";
  static const LOGIN = "login";

 }


