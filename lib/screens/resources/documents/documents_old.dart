// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
// import 'package:live_like_iron_man_flutter/screens/resources/documents/document_category.dart';
// import 'package:live_like_iron_man_flutter/utils/color.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
// import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
// import 'package:flutter/cupertino.dart';
// import '../../../utils/custom_widgets.dart';
//
// class Documents extends StatefulWidget {
//   const Documents({super.key});
//
//   @override
//   State<Documents> createState() => _DocumentsState();
// }
//
// class _DocumentsState extends State<Documents> {
//   @override
//   void initState() {
//     getData();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF333333),
//       appBar: CustomAppBar1(
//         title: 'Documents',
//         onTap: () {
//           Navigator.of(context).pop();
//         },
//       ),
//       body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
//           listener: (context, state) {},
//           builder: (context, state) {
//             if(state.status == LiveLikeIronMenStatus.getDocumentsLoading){
//               return const Center(child: CircularProgressIndicator(
//                 color: AppColors.whiteColor,
//               ));
//             }
//
//             if(state.status == LiveLikeIronMenStatus.getDocumentsSuccess){
//               return SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     const Divider(
//                       thickness: 0.5,
//                       color: Color(0xFF9D9D9D),
//                     ),
//                     const SizedBox(
//                       height: 6,
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         /* Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){
//                   return const DocumentCategory();
//                 }));*/
//                         pushScreen(
//                           context, withNavBar: false,
//                           screen: const DocumentCategory(),
//                           //  pageTransitionAnimation: DocumentCategory.cupertino,
//                         );
//                       },
//                       child: ListTile(
//                         leading: Padding(
//                           padding: const EdgeInsets.all(5.0),
//                           child: Image.asset(
//                             "assets/images/holybible.png",
//                             height: 60,
//                             width: 45,
//                           ),
//                         ),
//                         title: largeText16(context, "Holy Bible"),
//                         trailing: Image.asset("assets/images/forward.png",
//                             height: 18, width: 18),
//                       ),
//                     ),
//                     const SizedBox(
//                       height: 6,
//                     ),
//                     const Divider(
//                       thickness: 0.5,
//                       color: Color(0xFF9D9D9D),
//                     ),
//                     // const SizedBox(
//                     //   height: 6,
//                     // ),
//                     // ListTile(
//                     //   leading: Padding(
//                     //     padding: const EdgeInsets.all(6.0),
//                     //     child: Image.asset("assets/images/holybible.png",
//                     //         height: 60, width: 45),
//                     //   ),
//                     //   title: largeText16(context, "Lorem Ipsem"),
//                     //   trailing: Image.asset("assets/images/forward.png",
//                     //       height: 18, width: 18),
//                     // ),
//                     // const SizedBox(
//                     //   height: 6,
//                     // ),
//                     // const Divider(
//                     //   thickness: 0.5,
//                     //   color: Color(0xFF9D9D9D),
//                     // ),
//                     // const SizedBox(
//                     //   height: 6,
//                     // ),
//                     // ListTile(
//                     //   leading: Padding(
//                     //     padding: const EdgeInsets.all(6.0),
//                     //     child: Image.asset("assets/images/holybible.png",
//                     //         height: 60, width: 45),
//                     //   ),
//                     //   title: largeText16(context, "Lorem Ipsem"),
//                     //   trailing: Image.asset("assets/images/forward.png",
//                     //       height: 18, width: 18),
//                     // ),
//                     // const SizedBox(
//                     //   height: 6,
//                     // ),
//                     // const Divider(
//                     //   thickness: 0.5,
//                     //   color: Color(0xFF9D9D9D),
//                     // ),
//                   ],
//                 ),
//               );
//             }
//
//             if(state.status == LiveLikeIronMenStatus.getDocumentsError){
//               return Container();
//             }
//
//             return Container();
//           }),
//     );
//   }
//
//   void getData() async {
//     await BlocProvider.of<LiveLikeIronMenCubit>(context).getDocuments();
//   }
// }
