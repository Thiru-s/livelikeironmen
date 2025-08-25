// import 'dart:async';
// import 'dart:io';
//
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:flutter_native_splash/flutter_native_splash.dart';
// import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
// import 'package:live_like_iron_man_flutter/provider/notification_screen_provider.dart';
// import 'package:live_like_iron_man_flutter/repository/livelikeironmen_repository.dart';
// import 'package:live_like_iron_man_flutter/screens/auth/login_page.dart';
// import 'package:live_like_iron_man_flutter/screens/green_screen.dart';
// import 'package:live_like_iron_man_flutter/screens/welcome/welcome.dart';
// import 'package:live_like_iron_man_flutter/screens/yellow_screen.dart';
// import 'package:live_like_iron_man_flutter/splashscreen.dart';
// import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
// import 'package:live_like_iron_man_flutter/utils/color.dart';
// import 'package:live_like_iron_man_flutter/utils/constants.dart';
// import 'package:live_like_iron_man_flutter/utils/push_notificaiton_service.dart';
// import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
// import 'package:live_like_iron_man_flutter/utils/uni_services.dart';
// import 'package:provider/provider.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:uni_links/uni_links.dart';
// import 'package:velocity_x/velocity_x.dart';
//
//
// @pragma("vm:entry-point")
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage? message) async {
//   debugPrint("Firebase Messaging firebase is initialized in background");
//   print("REMOTE_MSG: ${message?.notification?.title ?? ''}");
//   // setupLocator();
//
//   await Firebase.initializeApp().then((value) async {
//     _storeValue(true);
//   });
// }
//
// Future<void> _storeValue(bool value) async {
//   print("inside storeValue 1");
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   await prefs.setBool(AppConstants.isNotificationReceivedBackground, value);
//   print("value in isNotificationReceivedBackground ${prefs.getBool(AppConstants.isNotificationReceivedBackground)}");
// }
//
// bool isIOSDevice = true;
// bool loginValue = false;
// void main() async{
//   WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
//   // await UniServices.init();
//
//   await Firebase.initializeApp();
//
//   FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
//
//
//   if (Platform.isAndroid) {
//     await FirebaseMessaging.instance.requestPermission(
//         alert: true, badge: true, provisional: false, sound: true);
//   } else {
//     await FirebaseMessaging.instance.requestPermission(
//       alert: true,
//       announcement: false,
//       badge: true,
//       carPlay: false,
//       criticalAlert: false,
//       provisional: false,
//       sound: true,
//     );
//   }
//   FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//   await PushNotificationService().setupInteractedMessage();
//   //
//   // ///notification permission
//   FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//   await flutterLocalNotificationsPlugin
//       .resolvePlatformSpecificImplementation<
//       IOSFlutterLocalNotificationsPlugin>()
//       ?.requestPermissions(
//     alert: true,
//     badge: true,
//     sound: true,
//   );
//
//   // WidgetsFlutterBinding.ensureInitialized();
//   // await Firebase.initializeApp();
//
//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown
//   ]);
//   await PreferenceManager.init();
//   getStoredValue();
//   await Future.delayed(const Duration(seconds: 2));
//   FlutterNativeSplash.remove();
//   runApp(const MyApp());
// //  runApp(const MyApp());
// }
//
// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> with WidgetsBindingObserver{
//
//   StreamSubscription? _sub;
//   String? _latestLink;
//
//
//   @override
//   void initState() {
//     _initDeepLinkListener();
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     // _sub?.cancel();
//     super.dispose();
//   }
//
//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) async {
//     super.didChangeAppLifecycleState(state);
//
//     if (state == AppLifecycleState.resumed) {
//       _loadStoredValue();
//     }
//   }
//
//   void _loadStoredValue() async{
//
//     WidgetsBinding.instance.addPostFrameCallback((timeStamp) async{
//       final notificationProvider = Provider.of<NotificationScreenProvider>(
//           navigatorKey.currentContext!,
//           listen: false);
//
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       await prefs.reload();
//       if (prefs.getBool(AppConstants.isNotificationReceivedBackground) !=
//           null) {
//         print(
//             "value here ${prefs.getBool(AppConstants.isNotificationReceivedBackground)}");
//         if (prefs.getBool(AppConstants.isNotificationReceivedBackground)!) {
//           print("onresume isNotificationReceivedBackground = true");
//
//           WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//             notificationProvider.setNotificationStatus(true);
//             // notificationProvir.checkNotificationApi();
//           });
//         } else {
//           print("onresume isNotificationReceivedBackground = false");
//         }
//       } else {
//         print("onresume isNotificationReceivedBackground = null");
//       }
//     });
//   }
//
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     final repository = LiveLikeIronMenRepository();
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(create: (context) => LiveLikeIronMenCubit(repository)),
//       ],
//       child: ResponsiveSizer(builder: (context, orientation, screenType) {
//         if (Platform.isAndroid) {
//           isIOSDevice = false;
//           // Android-specific code
//         }
//         else if (Platform.isIOS) {
//           // iOS-specific code
//           isIOSDevice = true;
//         }
//         print('isIOSDevice:$isIOSDevice');
//         SystemChrome.setPreferredOrientations([
//           DeviceOrientation.portraitUp,
//           DeviceOrientation.portraitDown,
//         ]);
//         return MultiProvider(
//           providers: [
//             ChangeNotifierProvider(create: (_) => NotificationScreenProvider()),
//           ],
//           child: MaterialApp(
//             title: 'Flutter Demo',
//             debugShowCheckedModeBanner: false,
//             theme: ThemeData(
//               colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff001548)),
//               useMaterial3: true,
//               unselectedWidgetColor: Colors.deepOrange,
//               // checkboxTheme: CheckboxThemeData(
//               //   checkColor:
//               // )
//               inputDecorationTheme: const InputDecorationTheme(
//                 errorStyle: TextStyle(
//                   color: Colors.red, // Change this to your desired color
//                 ),
//               ),
//             ),
//             navigatorKey: navigatorKey,
//             home: loginValue == true?const Welcome():const LoginPage(),
//           ),
//         );
//       }),
//     );
//   }
//
//   void _initDeepLinkListener() async{
//     _sub = linkStream.listen((String? link) {
//       if (link != null) {
//         setState(() {
//           _latestLink = link;
//         });
//         // Find the index of the last slash
//         // if(_latestLink!=null && _latestLink!.isNotEmpty){
//         //   int lastSlashIndex = _latestLink!.lastIndexOf("/");
//         //
//         //   // Extract the part after the last slash
//         //   String result = _latestLink!.substring(lastSlashIndex + 1);
//         //
//         //   print("deep link result = $result");
//         //   if (result=="green" /*|| AppConstants.isUserLoggedIn()*/) {
//         //     Navigator.pushReplacement(
//         //         navigatorKey.currentContext!,
//         //         MaterialPageRoute(
//         //             builder: (_) => const GreenScreen()));
//         //   }
//         // }
//
//         print("Received deep link: $link");
//
//       }
//     }, onError: (err) {
//       print("Error occurred: $err");
//     });
//
//     // Handle deep link when the app is launched via a link
//     try {
//       final initialLink = await getInitialLink();
//       if (initialLink != null) {
//         print('App opened with link: $initialLink');
//
//         // Process the deep link here
//         if(initialLink!=null && initialLink!.isNotEmpty){
//           int lastSlashIndex = initialLink!.lastIndexOf("/");
//
//           // Extract the part after the last slash
//           String result = initialLink.substring(lastSlashIndex + 1);
//
//           print("deep link result = $result");
//           // if (result=="green" /*|| AppConstants.isUserLoggedIn()*/) {
//           //   WidgetsBinding.instance.addPostFrameCallback((_){
//           //     if(navigatorKey.currentContext!=null){
//           //       Navigator.pushReplacement(
//           //           navigatorKey.currentContext!,
//           //           MaterialPageRoute(
//           //               builder: (_) => const GreenScreen()));
//           //     }else{
//           //       print("context not found");
//           //     }
//           //
//           //   });
//           // }
//           // if(result == "yellow"){
//           //   WidgetsBinding.instance.addPostFrameCallback((_){
//           //     if(navigatorKey.currentContext!=null){
//           //       Navigator.pushReplacement(
//           //           navigatorKey.currentContext!,
//           //           MaterialPageRoute(
//           //               builder: (_) => const YellowScreen()));
//           //     }else{
//           //       print("context not found");
//           //     }
//           //
//           //   });
//           // }
//           // result= "";
//
//         }
//       }
//     } catch (e) {
//       print('Failed to get initial link: $e');
//     }
//   }
// }
//
// Future<void> getStoredValue() async {
//   var token = PreferenceManager.getStringValue(key: TOKEN) ?? '';
//   var userID = PreferenceManager.getIntegerValue(key: UserID) ?? "";
//
//   if (token != '') {
//     loginValue = true;
//   }
//   print('loginValue:$loginValue');
// }
//
