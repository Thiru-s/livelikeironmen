import 'dart:async';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
//import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:live_like_iron_man_flutter/provider/notification_screen_provider.dart';
import 'package:live_like_iron_man_flutter/screens/notification/notification.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class PushNotificationService {
  String type = "",
      senderId = "",
      receiverId = "",
      username = "",
      deviceToken = "";

  Future<void> setupInteractedMessage() async {
    ///old
    // await Firebase.initializeApp();
    ///new
    await Firebase.initializeApp(
        // name: 'name-here1',
        // options: DefaultFirebaseOptions.currentPlatform,
        );

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage remoteMessage) {
      // type = remoteMessage.data['type'];
      //
      // if (type == "1") {
      //   // Navigator.pushReplacement(
      //   //     navigatorKey.currentContext!,
      //   //     MaterialPageRoute(builder: (context) => NotificationScreen(from: 'notification'))
      //   // );
      // }
      // else {
      //   // Navigator.pushReplacement(
      //   //     navigatorKey.currentContext!,
      //   //     MaterialPageRoute(builder: (context) =>
      //   //         ChatScreen(
      //   //           otherUserId: remoteMessage.data['sender_id'],
      //   //           userId: remoteMessage.data['receiver_id'],
      //   //           profileImage: '',
      //   //           userName: remoteMessage.data['username'],
      //   //           pageNavId: 1,
      //   //           myImage: '',
      //   //           deviceToken: remoteMessage.data['device_token'],
      //   //           fromNotification: true,
      //   //         )
      //   //     )
      //   // );
      // }
      //removeBadgeCount();
      if (remoteMessage != null && navigatorKey.currentContext != null) {
        if (AppConstants.isUserLoggedIn()) {
          Navigator.pushReplacement(
              navigatorKey.currentContext!,
              MaterialPageRoute(
                  builder: (context) => const NotificationPage()));
        }
      }
    });

    await enableIOSNotifications();
    await registerNotificationListeners();
  }

  registerNotificationListeners() async {
    AndroidNotificationChannel channel = androidNotificationChannel();

    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    var androidSettings =
        const AndroidInitializationSettings('@mipmap/ic_launcher');

    var iOSSettings = const DarwinInitializationSettings(
      requestSoundPermission: false,
      requestBadgePermission: false,
      requestAlertPermission: false,
    );

    var initSettings =
        InitializationSettings(android: androidSettings, iOS: iOSSettings);
    flutterLocalNotificationsPlugin.initialize(initSettings,
        onDidReceiveNotificationResponse: (notificationResponse) {
      // if (type == "1") {
      //   Navigator.pushReplacement(
      //       navigatorKey.currentContext!,
      //       MaterialPageRoute(builder: (context) => NotificationScreen(from: 'notification'))
      //   );
      // }
      // else {
      //   Navigator.pushReplacement(
      //       navigatorKey.currentContext!,
      //       MaterialPageRoute(builder: (context) =>
      //           ChatScreen(
      //             otherUserId: senderId,
      //             userId: receiverId,
      //             profileImage: '',
      //             userName: username,
      //             pageNavId: 1,
      //             myImage: '',
      //             deviceToken: deviceToken,
      //             fromNotification: true,
      //           )
      //       )
      //   );
      // }
      if (notificationResponse != null && navigatorKey.currentContext != null) {
        if (AppConstants.isUserLoggedIn()) {
          Navigator.pushReplacement(
              navigatorKey.currentContext!,
              MaterialPageRoute(
                  builder: (context) => const NotificationPage()));
        }
      }
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage? message) {
      // type = message?.data['type'];
      // print("notificaitontte = $type");
      // if(type == '2') {
      //   senderId = message?.data['sender_id'];
      //   receiverId = message?.data['receiver_id'];
      //   username = message?.data['username'];
      //   deviceToken = message?.data['device_token'];
      // }

      RemoteNotification? notification = message!.notification;
      AndroidNotification? android = message.notification?.android;

    //  updateBadgeCount(message);
      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              // icon: android.smallIcon,
              color: const Color(0xFF333333),
              icon: "@drawable/ic_launcher",
              largeIcon:
                  const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
              playSound: true,
            ),
          ),
        );
      }
    });
  }

  enableIOSNotifications() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  androidNotificationChannel() => const AndroidNotificationChannel(
        'high_importance_channel', // id
        'High Importance Notifications', // title
        importance: Importance.max,
      );

  Future<void> invokeTimer() async {
    Timer(const Duration(seconds: 3), () async {});
  }
}

Future<void> requestNotificationPermissions() async {
  final PermissionStatus status = await Permission.notification.request();

  if (status.isGranted) {
    // Permission granted, you can now schedule or display notifications.
  } else if (status.isDenied) {
    // Permission denied, show a message or guide the user to enable it in settings.
  } else if (status.isPermanentlyDenied) {
    // Permission permanently denied, ask the user to enable it in settings.
  }
}

/*void updateBadgeCount(RemoteMessage? message) {
  print("inside updateBadgeCount");
  if (Platform.isIOS) {
    if (message != null) {
      FlutterAppBadger.updateBadgeCount(1);
    }
  }
  if (navigatorKey.currentContext != null) {
    final notificationProvider = Provider.of<NotificationScreenProvider>(
        navigatorKey.currentContext!,
        listen: false);
    notificationProvider.setNotificationStatus(true);
  }
}

void removeBadgeCount({bool isFromNotificationScreen = false}) {
  // final notificationProvider = Provider.of<NotificationScreenProvider>(navigatorKey.currentContext!, listen: false);

  if (Platform.isIOS) {
    FlutterAppBadger.removeBadge();
    if (navigatorKey.currentContext != null) {
      final notificationProvider = Provider.of<NotificationScreenProvider>(
          navigatorKey.currentContext!,
          listen: false);
      notificationProvider.setNotificationStatus(true);
    }
  }
  if (isFromNotificationScreen) {
    FlutterAppBadger.removeBadge();
    if (navigatorKey.currentContext != null) {
      final notificationProvider = Provider.of<NotificationScreenProvider>(
          navigatorKey.currentContext!,
          listen: false);
      notificationProvider.setNotificationStatus(true);
    }
  }
}*/
