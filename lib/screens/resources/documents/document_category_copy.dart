//
//
// import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:live_like_iron_man_flutter/screens/resources/documents/document_details.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
// import '../../../utils/custom_widgets.dart';
//
// class DocumentCategory extends StatefulWidget {
//   final String title;
//   const DocumentCategory({super.key,required this.title});
//
//   @override
//   State<DocumentCategory> createState() => _DocumentCategoryState();
// }
//
// class _DocumentCategoryState extends State<DocumentCategory> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF333333),
//       appBar:CustomAppBar1(title: widget.title.toString(), onTap: (){ Navigator.of(context).pop();},),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const Divider(
//               thickness: 0.5,
//               color: Color(0xFF9D9D9D),
//             ),
//             const SizedBox(height: 6,),
//             GestureDetector(
//               onTap: (){
//                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){
//                    return const DocumentDetails(documentUrl: '',);
//                  }));
//               },
//               child: ListTile(
//                 leading: Padding(
//                   padding: const EdgeInsets.all(5.0),
//                   child: Image.asset("assets/images/holybible.png",height: 60,width: 45,),
//                 ),
//                 title: largeText16(context, "Episode 1"),
//                 trailing: Image.asset("assets/images/forward.png",height: 18,width: 18),
//               ),
//             ),
//             const SizedBox(
//               height: 6,
//             ),
//             const Divider(
//               thickness: 0.5,
//               color: Color(0xFF9D9D9D),
//             ),
//             const SizedBox(
//               height: 6,
//             ),
//             GestureDetector(
//               onTap: (){
//                 Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){
//                   return const DocumentDetails(documentUrl: '',);
//                 }));
//               },
//               child: ListTile(
//                 leading: Padding(
//                   padding: const EdgeInsets.all(6.0),
//                   child: Image.asset("assets/images/holybible.png",height: 60,width: 45),
//                 ),
//                 title: largeText16(context, "Episode 2"),
//                 trailing: Image.asset("assets/images/forward.png",height: 18,width: 18),
//               ),
//             ),
//             const SizedBox(
//               height: 6,
//             ),
//             const Divider(
//               thickness: 0.5,
//               color: Color(0xFF9D9D9D),
//             ),
//             const SizedBox(
//               height: 6,
//             ),
//             ListTile(
//               leading: Padding(
//                 padding: const EdgeInsets.all(6.0),
//                 child: Image.asset("assets/images/holybible.png",height: 60,width: 45),
//               ),
//               title: largeText16(context, "Episode 3"),
//               trailing: Image.asset("assets/images/forward.png",height: 18,width: 18),
//               onTap: (){
//                 Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){
//                   return const DocumentDetails(documentUrl: '',);
//                 }));
//               },
//             ),
//             const SizedBox(
//               height: 6,
//             ),
//             const Divider(
//               thickness: 0.5,
//               color: Color(0xFF9D9D9D),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
