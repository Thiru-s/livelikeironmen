//
//
// import 'package:flutter/material.dart';
// import 'package:live_like_iron_man_flutter/screens/resources/documents/documents.dart';
// import 'package:live_like_iron_man_flutter/screens/resources/html/html_document_screen.dart';
// import 'package:live_like_iron_man_flutter/screens/resources/videos/videos.dart';
// import 'package:live_like_iron_man_flutter/screens/welcome/welcome.dart';
// import 'package:live_like_iron_man_flutter/utils/color.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_appbar.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_drawer.dart';
// import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
// import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
// import '../../../utils/custom_widgets.dart';
//
// class Resource extends StatefulWidget {
//   const Resource({super.key});
//
//   @override
//   State<Resource> createState() => _ResourceState();
// }
//
// class _ResourceState extends State<Resource> {
//   String firstName = "";
//   String profileImageUrl ="";
//   @override
//   void initState() {
//     String tone = PreferenceManager.getStringValue(key: "token").toString()??'';
//     getStoredValue();
//     super.initState();
//   }
//   Future<void> getStoredValue() async {
//     firstName = PreferenceManager.getStringValue(key: "firstName") ?? '';
//     profileImageUrl = PreferenceManager.getStringValue(key: 'profileImageUrl') ?? "";
//   }
//   @override
//   Widget build(BuildContext context) {
//       return PopScope(
//         canPop: true, //When false, blocks the current route from being popped.
//         onPopInvoked: (didPop) {
//
//           //do your logic here:
//           pushWelcomePage(context);
//           // setStatusBarColor(
//           //   statusBarColorPrimary,
//           //   statusBarIconBrightness: Brightness.light,
//           // );
//           // finish(context);
//         },
//         child: Scaffold(
//          backgroundColor: const Color(0xFF333333),
//           appBar:CustomAppBar1(title: 'Resource',
//             onTap: (){pushWelcomePage(context);},
//           ),
//           drawer:  CustomDrawer(),
//          // appBar: const CustomAppBar1(title: 'Resource'),
//           body: RefreshIndicator(
//             onRefresh: _onRefresh,
//             child: SingleChildScrollView(
//               physics: const AlwaysScrollableScrollPhysics(),
//               child: Column(
//                 children: [
//                   const Divider(
//                     thickness: 0.5,
//                     color: Color(0xFF9D9D9D),
//                   ),
//                   const SizedBox(
//                     height: 6,
//                   ),
//                   GestureDetector(
//                     onTap: (){
//                    /*   Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){
//                         return const Documents();
//                       }));*/
//                       pushScreen(context, withNavBar: false,
//                         screen: const Documents(title: "Biblical Resource",),
//                         pageTransitionAnimation: PageTransitionAnimation.cupertino,
//                       );
//                     },
//                     child: ListTile(
//                       leading: Padding(
//                         padding: const EdgeInsets.all(5.0),
//                         child: Image.asset("assets/images/pdf.png",height: 60,width: 45,),
//                       ),
//                       title: largeText16(context, "Biblical Resource"),
//                       trailing: Image.asset("assets/images/forward.png",height: 18,width: 18),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 6,
//                   ),
//                   const Divider(
//                     thickness: 0.5,
//                     color: Color(0xFF9D9D9D),
//                   ),
//                   const SizedBox(
//                     height: 6,
//                   ),
//                   GestureDetector(
//                     onTap: (){
//                       pushScreen(context, withNavBar: false,
//                         screen: const Videos(title:"Biblical Visual Content"),
//                         pageTransitionAnimation: PageTransitionAnimation.cupertino,
//                       );
//                     },
//                     child: ListTile(
//                       leading: Padding(
//                         padding: const EdgeInsets.all(6.0),
//                         child: Image.asset("assets/images/video.png",height: 60,width: 45),
//                       ),
//                       title: largeText16(context, "Biblical Visual Content"),
//                       trailing: Image.asset("assets/images/forward.png",height: 18,width: 18),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 6,
//                   ),
//                   const Divider(
//                     thickness: 0.5,
//                     color: Color(0xFF9D9D9D),
//                   ),
//                   GestureDetector(
//                     onTap: (){
//                       pushScreen(context, withNavBar: false,
//                         screen: const HtmlDocumentScreen(title:"Biblical Website"),
//                         pageTransitionAnimation: PageTransitionAnimation.cupertino,
//                       );
//                     },
//                     child: ListTile(
//                       leading: const Padding(
//                         padding: EdgeInsets.all(6.0),
//                         // child: Image.asset("assets/images/video.png",height: 60,width: 45),
//                         child: Icon(Icons.note,size:45,color: Colors.red,),
//                       ),
//                       title: largeText16(context, "Biblical Website",),
//                       trailing: Image.asset("assets/images/forward.png",height: 18,width: 18),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 6,
//                   ),
//                   const Divider(
//                     thickness: 0.5,
//                     color: Color(0xFF9D9D9D),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     }
//   void pushWelcomePage(BuildContext context) {
//     // Pop all routes until you reach the root route
//     while (Navigator.of(context).canPop()) {
//       Navigator.of(context).pop();
//     }
//
//     // Push the LoginPage
//     pushScreen(
//       context,
//       screen: const Welcome(),
//       pageTransitionAnimation: PageTransitionAnimation.cupertino,
//     );
//     // Navigator.pushAndRemoveUntil(
//     //   context,
//     //   MaterialPageRoute(builder: (context) => const Welcome()),
//     //       (Route<dynamic> route) => false,
//     // );
//   }
//
//   Future<void> _onRefresh() async{
//     setState(() {
//
//     });
//   }
// }
