import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:live_like_iron_man_flutter/screens/auth/login_page.dart';
import 'package:live_like_iron_man_flutter/utils/constants.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';

bool localIsDarkMode = false;

const String twitterApiKey = 'XObbBAZ0kyVWKNEkR7OoUTLcX';
const String twitterApiSecretKey = 'z3HEk9dksBwqhj50SAGpD4lXkvTFtk7OkbVU9aIHUKfntN1zOC';
File? _selectedImage;

class AppConstants {
  static const String fontFamily = "Inter";




  static const String termsAndCondition = "Terms And Conditions";
  static const String privacyPolicy = "Privacy Policy";
  static const String aboutUs = "About Us";

  static const String editPrayerRequestScreen = "editPrayerRequestScreen";
  static const String editDevotionScreen = "editDevotionScreen";

  static const String isFromPrayerRequestScreen = "isFromPrayerRequestScreen";

  static const String yourAccountIsInactivated = "Your Account is inactivated BY Admin !";


  static const String isNotificationReceivedBackground =
      "isNotificationReceivedBackground";



  ///1: recent,2:Ascending,3:Descending,4: last three month,5:last month,6:last week,7:latest post,8:Most like,9: highest tips

  static RegExp regExpForEmail() => RegExp(
    r'^[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,4}$',
  );



  /// if number come after @ below function will return true
  static RegExp regExpForEmail2() => RegExp(r'@\d+');

  static RegExp regExpForPassword() =>
      RegExp(r"(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)");

  static alphabetOnlyFormatter() =>
      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'));


  static Future<bool> isInternetConnected() async {
    // InternetConnectionChecker
    bool result = await InternetConnectionChecker().hasConnection;
    return result;
  }

  static TimeOfDay convertDateTimeToTimeOfDay(DateTime dateTime) {
    return TimeOfDay(hour: dateTime.hour, minute: dateTime.minute);
  }

  static void moveToLoginScreen(BuildContext context) {
    PreferenceManager.clearPreferences();
    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context){
      return const LoginPage();
    }), (_)=>false);
  }

  static bool isUserLoggedIn(){
    bool isUserLoggedIn = false;
    String token = PreferenceManager.getStringValue(key: TOKEN)??"";
    if(token.isNotEmpty){
      isUserLoggedIn = true;
    }
    return isUserLoggedIn;
  }
  static String getTime(DateTime date) {
    String timeDifference = "";
    if (date != null) {
      print("startTime before converting to local= ${date}");
      // var startTime = data.createdAt!;
      // var startTime = data.createdAt!.toLocal();
      var startTime = convertUtcToLocal(date);
      var endTime = DateTime.now();
      print("startTime = $startTime");
      print("endTime = $endTime");

      Duration difference = endTime.difference(startTime);
      if (difference.inMinutes < 1) {
        // timeDifference = "${difference.inSeconds} ${Strings.secondsAgo}";
        timeDifference = Strings.secondsAgo(difference.inSeconds.toString());

        ///seconds ago
      } else if (difference.inHours < 1) {
        timeDifference = Strings.minutesAgo(difference.inMinutes.toString());

        ///${difference.inMinutes} ${Strings.minutesAgo}"

        ///minutes ago
      } else if (difference.inHours <= 24) {
        timeDifference = Strings.hoursAgo(difference.inHours.toString());

        ///"${difference.inHours} ${Strings.hoursAgo}

        ///hours ago
      } else if (difference.inHours > 24 && difference.inDays < 7) {
        timeDifference = Strings.daysAgo(difference.inDays.toString());

        ///"${difference.inDays} ${Strings.daysAgo} "

        ///days ago
      } else if (difference.inDays >= 7) {
        timeDifference = Strings.weeksAgo((difference.inDays ~/ 7).toString());

        ///"${(difference.inDays ~/ 7).toString()} ${Strings.weeksAgo}"

        ///weeks ago
      }

      debugPrint("time difference $difference");
    }
    return timeDifference;
  }

}




