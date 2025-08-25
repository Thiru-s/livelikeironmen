// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
// import 'package:live_like_iron_man_flutter/model/get_all_support_response.dart';
// import 'package:live_like_iron_man_flutter/model/get_video_detail_response.dart';
// import 'package:live_like_iron_man_flutter/screens/latest_news/video_player2.dart';
// import 'package:live_like_iron_man_flutter/screens/welcome/welcome.dart';
// import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
// import 'package:live_like_iron_man_flutter/utils/color.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
// import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
// import 'package:youtube_player_flutter/src/utils/youtube_player_controller.dart';
// import '../../../utils/custom_widgets.dart';
//
// class LatestNewsScreen extends StatefulWidget {
//   // final String videoId;
//   final String title;
//   final YoutubePlayerController youTubeController;
//   final YoutubePlayerController? Function(YoutubePlayerController youtubeController)? youtubeControllerListener;
//
//   const LatestNewsScreen({
//     super.key,
//     // required this.videoId,
//     required this.title, required this.youTubeController,
//     required this.youtubeControllerListener
//   });
//
//   @override
//   State<LatestNewsScreen> createState() => _LatestNewsScreenState();
// }
//
// class _LatestNewsScreenState extends State<LatestNewsScreen> {
//   List<SupportVideoData> videoList = [];
//
//   // late YoutubePlayerController _controller;
//   bool isAppBarVisible = true;
//
//   @override
//   void initState() {
//     // _controller = YoutubePlayerController(
//     //   initialVideoId: 'iLnmTe5Q2Qw',
//     //   flags: YoutubePlayerFlags(
//     //     autoPlay: true,
//     //     mute: true,
//     //   ),
//     // );
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.portraitUp,
//       DeviceOrientation.portraitDown
//     ]);
//     getData();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: true,
//       onPopInvoked: (didPop) {
//         //do your logic here:
//         // widget.youTubeController.pause();
//
//       },      child: Scaffold(
//         backgroundColor: const Color(0xFF333333),
//         appBar: isAppBarVisible?CustomAppBar1(
//           title: widget.title.toString(),
//           onTap: () {
//             widget.youTubeController.pause();
//             // // SystemChrome.setPreferredOrientations([
//             // //   DeviceOrientation.portraitUp,
//             // //   DeviceOrientation.portraitDown,
//             // // ]);
//             // Navigator.of(context).pop();
//             pushWelcomePage(context);
//           },
//         ):null,
//         body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
//             listener: (context, state) {
//           if (state.status == LiveLikeIronMenStatus.getSupportSuccess) {
//             GetAllSupportResponse getAllSupportResponse =
//                 state.responseData?.response as GetAllSupportResponse;
//             videoList.clear();
//             if (getAllSupportResponse.data != null &&
//                 getAllSupportResponse.data != null) {
//               videoList.addAll(getAllSupportResponse.data!);
//             }
//             // showToast(
//             //     context: context,
//             //     message: getDocumentDetailResponse.message.toString());
//           }
//
//           if (state.status == LiveLikeIronMenStatus.getSupportError) {
//             String message = state.errorData?.message ?? state.error ?? "";
//             showToast(context: context, message: message);
//             if(message == AppConstants.yourAccountIsInactivated){
//               AppConstants.moveToLoginScreen(context);
//             }
//           }
//         }, builder: (context, state) {
//           if (state.status == LiveLikeIronMenStatus.getSupportLoading) {
//             return const Center(
//                 child: CircularProgressIndicator(
//               color: AppColors.whiteColor,
//             ));
//           }
//
//           if (state.status == LiveLikeIronMenStatus.getSupportError) {
//             return Container();
//           }
//
//           // if (state.status == LiveLikeIronMenStatus.getDocumentDetailSuccess) {
//           return RefreshIndicator(
//             onRefresh: _refreshPage,
//             child: SingleChildScrollView(
//               physics: const AlwaysScrollableScrollPhysics(),
//               child: Column(
//                 children: [
//                   videoList.isNotEmpty
//                       ? ListView.builder(
//                           // padding: const EdgeInsets.only(bottom: 100),
//                           shrinkWrap: true,
//                           physics: const NeverScrollableScrollPhysics(),
//                           itemCount: videoList.length,
//                           itemBuilder: (context, index) {
//                             final data = videoList[index];
//
//                             return Padding(
//                               padding: const EdgeInsets.all(20.0,),
//                               child: Column(
//                                 children: [
//                                   GestureDetector(
//                                     onTap: () {
//                                       // pushScreen(
//                                       //   context, withNavBar: false,
//                                       // Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){
//                                       //   return  DocumentDetails(title: widget.title.toString(),
//                                       //     documentDetail: vid,);
//                                       // }));
//                                     },
//
//                                     child: VideoPlayer(
//                                       // youTubeController:widget.youTubeController,
//                                       videoDetail: data,onBackPressOrScreenChange: (value){
//                                       setState(() {
//                                         if(value){
//                                           isAppBarVisible = false;
//                                         }else{
//                                           isAppBarVisible = true;
//                                         }
//                                       });
//                                        return true;
//                                     },
//                                         youtubeControllerListener:(youtubeController){
//                                         if(widget.youtubeControllerListener!=null){
//                                           widget.youtubeControllerListener!(youtubeController);
//                                         }
//                                         return null;
//                                         }
//                                     ),
//                                   ),
//
//                                 ],
//                               ),
//                             );
//                           },
//                         )
//                       : Align(
//                     alignment: Alignment.center,
//                         child: Center(
//                             child: largeText16(
//                                 context, 'There is no videos available',
//                                 fontSize: 18,textColor: AppColors.whiteColor)),
//                       ),
//
//                 ],
//               ),
//             ),
//           );
//           // }
//
//           return Container();
//         }),
//       ),
//     );
//   }
//
//   Future<void> getData() async {
//     await BlocProvider.of<LiveLikeIronMenCubit>(context)
//         .getSupportVideo();
//   }
//
//   Future<void> _refreshPage() async {
//     await getData();
//   }
//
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
//
//   }
// }
