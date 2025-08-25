// import 'dart:ui';
//
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
// import 'package:live_like_iron_man_flutter/model/get_home_screen_banner_response.dart';
// import 'package:live_like_iron_man_flutter/provider/notification_screen_provider.dart';
// import 'package:live_like_iron_man_flutter/screens/bottom_navbar.dart';
// import 'package:live_like_iron_man_flutter/screens/notification/notification.dart';
// import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
// import 'package:live_like_iron_man_flutter/utils/color.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_appbar.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_drawer.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
// import 'package:badges/badges.dart' as badges;
// import 'package:live_like_iron_man_flutter/utils/push_notificaiton_service.dart';
// import 'package:provider/provider.dart';
// import '../../utils/shared_preference.dart';
//
//
//
// class Welcome extends StatefulWidget {
//   const Welcome({super.key});
//
//   @override
//   State<Welcome> createState() => _WelcomeState();
// }
//
// class _WelcomeState extends State<Welcome> {
//   String firstName = "";
//   String profileImageUrl ="";
//   String bannerImageUrl ="";
//   @override
//   void initState() {
//     String tone = PreferenceManager.getStringValue(key: "token").toString()??'';
//     getStoredValue();
//     print("token in welcome");
//     print(tone);
//     super.initState();
//
//
// ////new code
//     ///gives you message on which user taps
//     ///and it opened the from terminated state
//     FirebaseMessaging.instance.getInitialMessage().then((message) {
//       if (message != null) {
//         print("message 2 ${message.toMap()}");
//         debugPrint("message 2 ${message.data}");
//         print("message data 1=${message.data['type']}");
//         // final routeFromMessage = message.data["route"];
//
//         print("getInitialMessage called");
//         debugPrint("getInitialMessage called");
//
//         // _moveToRespectiveScreenAccToNotificationNew(message);
//         // if (navigatorKey.currentContext != null) {
//         final notificationScreenProvider =
//         Provider.of<NotificationScreenProvider>(
//             navigatorKey.currentContext!,
//             listen: false);
//         notificationScreenProvider.setNotificationStatus(true);
//         // }
//
//         if(AppConstants.isUserLoggedIn()){
//           Navigator.of(context).push(MaterialPageRoute(builder: (context) {
//             return const NotificationPage();
//           }));
//         }
//       }
//     });
//
//     /////
//     _getBannerImage();
//   }
//
//
//   Future<void> getStoredValue() async {
//     firstName = PreferenceManager.getStringValue(key: "firstName") ?? '';
//     profileImageUrl = PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
//     setState(() {}); // Update the state
//   }
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     final arguments = ModalRoute.of(context)?.settings.arguments;
//     getStoredValue(); // Refresh the data
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double screenWidth = MediaQuery.of(context).size.width;
//     double screenHeight = MediaQuery.of(context).size.height;
//     // double height = appBar.preferredSize.height;
//     final statusBarHeight = View.of(context).viewPadding.top;
//
//     return Scaffold(
//       backgroundColor: AppColors.bgColor,
//       appBar:CustomAppBar(
//           title: 'Welcome $firstName!',
//           titleCenter:false,
//           notificationWidget: MyInkWell(
//             onTap: ()async{
//               // Handle the notification icon tap here
//               Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){
//                 return const NotificationPage();
//               }));
//             },
//             // child: Padding(
//             //   padding: const EdgeInsets.only(right: 19),
//             //   child: Image.asset(
//             //     "assets/images/notification.png",
//             //     height: 18,
//             //     width: 17,
//             //   ),
//             // ),
//             // child: Badge(
//             //   isLabelVisible: value.notificationStatus,
//             //   smallSize: 10,
//             //   // largeSize: 50,
//             //   child: const Icon(
//             //     MyFlutterApp.bell,
//             //     color: AppColors.appGreenColor,
//             //   ),
//             // ),
//             child: Consumer<NotificationScreenProvider>(
//               builder: (context,value,child){
//                 return  value.notificationStatus?Stack(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(right: 19),
//                       child: Image.asset(
//                         "assets/images/notification.png",
//                         height: 18,
//                         width: 17,
//                       ),
//                     ),
//                     Positioned(
//                       right: 14,
//                       top: 0,
//                       child: Container(
//                         width: 12,
//                         height: 12,
//                         decoration: const BoxDecoration(
//                             color: Colors.deepOrange,
//                             shape: BoxShape.circle
//                         ),
//                       ),
//                     )
//
//                   ],
//                 ): Stack(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(right: 19),
//                       child: Image.asset(
//                         "assets/images/notification.png",
//                         height: 18,
//                         width: 17,
//                       ),
//                     ),
//                     // Positioned(
//                     //   right: 14,
//                     //   top: 0,
//                     //   child: Container(
//                     //     width: 12,
//                     //     height: 12,
//                     //     decoration: BoxDecoration(
//                     //       color: AppColors.appGreenColor,
//                     //       shape: BoxShape.circle
//                     //     ),
//                     //   ),
//                     // )
//                   ],
//                 );
//                 // return value.notificationStatus?badges.Badge(
//                 //   showBadge: value.notificationStatus,
//                 //   // smallSize: 10,
//                 //   // largeSize: 50,
//                 //   // badgeContent: Text('3'),
//                 //   child:  const Icon(
//                 //     size: 20,
//                 //     MyFlutterApp.bell,
//                 //     color: AppColors.appGreenColor,
//                 //   ),
//                 // ): Padding(
//                 //   padding: const EdgeInsets.only(right: 19),
//                 //   child: Image.asset(
//                 //     "assets/images/notification.png",
//                 //     height: 18,
//                 //     width: 17,
//                 //   ),
//                 // );
//               },
//             ),
//           )
//       ),
//       drawer:  const CustomDrawer(),
//
//       body: RefreshIndicator(
//         onRefresh: _onRefresh,
//         child: SingleChildScrollView(
//           physics: const AlwaysScrollableScrollPhysics(),
//           child: Container(
//             // height: MediaQuery.of(context).size.height-80-statusBarHeight,
//             height: MediaQuery.of(context).size.height-80,///-statusBarHeight
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 Expanded(
//                     flex: 9,
//                     child: BlocConsumer<LiveLikeIronMenCubit,LiveLikeIronMenState>(
//                       listener: (context,state){
//                         if (state.status == LiveLikeIronMenStatus.getHomeScreenBannerSuccess) {
//                           GetHomeScreenBannerResponse getHomeScreenBannerResponse =
//                           state.responseData?.response as GetHomeScreenBannerResponse;
//                           if(getHomeScreenBannerResponse!=null &&
//                               getHomeScreenBannerResponse.data!=null && getHomeScreenBannerResponse.data!.bannerUrl!=null){
//                             bannerImageUrl = getHomeScreenBannerResponse.data!.bannerUrl.toString();
//                             setState(() {
//
//                             });
//                           }
//                         }
//
//                         if (state.status == LiveLikeIronMenStatus.getHomeScreenBannerError) {
//                           String message = state.errorData?.message ?? state.error ?? "";
//                           showToast(context: context, message: message);
//
//                           if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
//                             AppConstants.moveToLoginScreen(context);
//                           }
//                         }
//                       },
//
//                       builder: (context,state){
//                         // return Image.asset("assets/images/welcome_back.png",width: double.infinity, fit: BoxFit.cover,);
//
//                         return CachedNetworkImage(
//                           imageUrl:
//                           bannerImageUrl,
//                           imageBuilder:
//                               (context, imageProvider) =>
//                               Container(
//                                 // height: 150,
//                                 width: double.infinity,
//                                 decoration: BoxDecoration(
//                                   // shape: BoxShape.circle,
//                                   // borderRadius: BorderRadius.circular(borderRadiusValue),
//                                   // borderRadius:
//                                   // const BorderRadius.only(
//                                   //   topLeft: Radius.circular(2),
//                                   //   topRight: Radius.circular(2),
//                                   // ),
//                                   image: DecorationImage(
//                                     image: imageProvider,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                           placeholder: (context, url) =>
//                               Stack(
//                                 children: [
//                                   Image.asset("assets/images/welcome_back.png",width: double.infinity, fit: BoxFit.cover,),
//                                   const SizedBox(
//                                       width: 20,
//                                       height: 20,
//                                       child:
//                                       CircularProgressIndicator()),
//                                 ],
//                               ),
//                           errorWidget: (context, url, error) =>
//                               Image.asset("assets/images/welcome_back.png",width: double.infinity, fit: BoxFit.cover,),
//                         );
//                       },
//
//                     )),
//                 Expanded(
//                   flex: 4,
//                   child: Row(
//                     children: [
//                       Flexible(
//                         child: GestureDetector(
//                             onTap:(){
//                               Navigator.of(context).push(MaterialPageRoute(builder: (context) =>  const BottomNavBar(initialIndex:0),));
//                             },
//                             child: Image.asset("assets/images/daily_kiskstart.png",width:  MediaQuery.of(context).size.width/2,fit: BoxFit.fitWidth,)),
//                       ),
//                       Flexible(
//                         child: GestureDetector(
//                             onTap: (){
//                               Navigator.of(context).push(MaterialPageRoute(builder: (context) => const BottomNavBar(initialIndex:2),));
//                             },
//                             child: Image.asset("assets/images/prayer_engine.png",width:  MediaQuery.of(context).size.width/2,fit: BoxFit.fitWidth,)),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Expanded(
//                   flex: 4,
//                   child: Row(
//                     children: [
//                       GestureDetector(
//                           onTap:(){
//                             Navigator.of(context).push(MaterialPageRoute(builder: (context) => const BottomNavBar(initialIndex:1),));
//                           },
//                           child: Image.asset("assets/images/resource_lib.png",height: 196,width:  MediaQuery.of(context).size.width/2,fit: BoxFit.fitWidth,)),
//                       GestureDetector(
//                           onTap: (){
//                             Navigator.of(context).push(MaterialPageRoute(builder: (context) => const BottomNavBar(initialIndex:3),));
//                             // Navigator.of(context).push(MaterialPageRoute(builder: (context) => const SupportScreen(title:"Latest News"),));
//                           },
//                           // child: Image.asset("assets/images/donate_welcome.png",height: 197,width:  MediaQuery.of(context).size.width/2,fit: BoxFit.fitWidth,)),
//                           child: Image.asset("assets/images/support.jpg",height: 197,width:  MediaQuery.of(context).size.width/2,fit: BoxFit.fitWidth,)),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//
//     );
//   }
//
//   Future<void> _getBannerImage() async{
//     await BlocProvider.of<LiveLikeIronMenCubit>(context).getHomeScreenBanner();
//   }
//
//   Future<void> _onRefresh() async{
//     await _getBannerImage();
//   }
// }
//
