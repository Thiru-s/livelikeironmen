// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:live_like_iron_man_flutter/screens/auth/login_page.dart';
// import 'package:live_like_iron_man_flutter/screens/green_screen.dart';
// import 'package:live_like_iron_man_flutter/screens/yellow_screen.dart';
// import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
// import 'package:live_like_iron_man_flutter/utils/push_notificaiton_service.dart';
// import 'package:uni_links/uni_links.dart';

// class UniServices {
//   static String _code ="";
//   static String get code => _code;
//   static bool get hasCode => _code.isNotEmpty;

//   static void reset() => _code = "";

//   static init()async{
//     try{
//       final Uri? uri = await getInitialUri();
//       uniHandler(uri);
//     } on PlatformException{
//       print("PlaformException");
//       print("Failed to receive the code");
//     } on FormatException {
//       print("Wrong format code received");
//     }catch(e){
//       print("Exception ${e.toString()}");
//     }

//     uriLinkStream.listen((Uri? uri)async{
//       uniHandler(uri);
//     },onError: (error){
//       print("OnUriLink error: $error");
//     }
//     );
//   }

//   static uniHandler(Uri? uri){
//     if(uri == null || uri.queryParameters.isEmpty) return;

//     Map<String,String> param =  uri.queryParameters;

//     String receiveCode = param['code']??'';
//     print("receivedCode = $receiveCode");
//     if(receiveCode == "green"){
//       if (AppConstants.isUserLoggedIn()) {
//         Navigator.pushReplacement(
//             navigatorKey.currentContext!,
//             MaterialPageRoute(
//                 builder: (_) => const GreenScreen()));
//       }else{
//         Navigator.pushReplacement(
//             navigatorKey.currentContext!,
//             MaterialPageRoute(
//                 builder: (_) => const LoginPage()));
//       }
//     }else if (receiveCode == "yellow"){
//       if (AppConstants.isUserLoggedIn()) {
//         Navigator.pushReplacement(
//             navigatorKey.currentContext!,
//             MaterialPageRoute(
//                 builder: (_) => const YellowScreen()));
//       }else{
//         Navigator.pushReplacement(
//             navigatorKey.currentContext!,
//             MaterialPageRoute(
//                 builder: (_) => const LoginPage()));
//       }
//     }else{
//       print("no valid code received");
//     }
//   }
// }