import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/get_video_detail_response.dart';
import 'package:live_like_iron_man_flutter/screens/resources/documents/document_details.dart';
import 'package:live_like_iron_man_flutter/screens/resources/videos/video_player2.dart';
import 'package:live_like_iron_man_flutter/screens/welcome/video_player.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../../utils/custom_widgets.dart';

class VideoCategory extends StatefulWidget {
  final String videoId;
  final String title;

  const VideoCategory({
    super.key,
    required this.videoId,
    required this.title,
  });

  @override
  State<VideoCategory> createState() => _VideoCategoryState();
}

class _VideoCategoryState extends State<VideoCategory> {
  List<VideoDetail> videoList = [];

  // late YoutubePlayerController _controller;
  bool isAppBarVisible = true;

  @override
  void initState() {
    // _controller = YoutubePlayerController(
    //   initialVideoId: 'iLnmTe5Q2Qw',
    //   flags: YoutubePlayerFlags(
    //     autoPlay: true,
    //     mute: true,
    //   ),
    // );

    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF333333),
      appBar: isAppBarVisible?CustomAppBar1(
        title: widget.title.toString(),
        onTap: () {
          // SystemChrome.setPreferredOrientations([
          //   DeviceOrientation.portraitUp,
          //   DeviceOrientation.portraitDown,
          // ]);
          Navigator.of(context).pop();
        },
      ):null,
      body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
          listener: (context, state) {
        if (state.status == LiveLikeIronMenStatus.getVideoDetailSuccess) {
          GetVideoDetailResponse getDocumentDetailResponse =
              state.responseData?.response as GetVideoDetailResponse;
          videoList.clear();
          if (getDocumentDetailResponse.data != null &&
              getDocumentDetailResponse.data!.videoDetails != null) {
            videoList.addAll(getDocumentDetailResponse.data!.videoDetails!);
          }
          // showToast(
          //     context: context,
          //     message: getDocumentDetailResponse.message.toString());
        }

        if (state.status == LiveLikeIronMenStatus.getVideoDetailError) {
          String message = state.errorData?.message ?? state.error ?? "";
          showToast(context: context, message: message);
          if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
            AppConstants.moveToLoginScreen(context);
          }
        }
      }, builder: (context, state) {
        if (state.status == LiveLikeIronMenStatus.getVideoDetailLoading) {
          return const Center(
              child: CircularProgressIndicator(
            color: AppColors.whiteColor,
          ));
        }

        if (state.status == LiveLikeIronMenStatus.getVideoDetailError) {
          return Container();
        }

        // if (state.status == LiveLikeIronMenStatus.getDocumentDetailSuccess) {
        return RefreshIndicator(
          onRefresh: _refreshPage,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                videoList.isNotEmpty
                    ? ListView.builder(
                        // padding: const EdgeInsets.only(bottom: 100),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: videoList.length,
                        itemBuilder: (context, index) {
                          final data = videoList[index];

                          return Padding(
                            padding: const EdgeInsets.all(20.0,),
                            child: Column(
                              children: [
                                // VideoPlayer(videoDetail: data,onFullScreenModePressed: (value){
                                //   // setState(() {
                                //   //   if(value){
                                //   //     isAppBarVisible = false;
                                //   //   }else{
                                //   //     isAppBarVisible = true;
                                //   //   }
                                //   // });
                                //    return true;
                                // },),
                                VideoPlayer2(videoDetail: data,onFullScreenModePressed:(value){
                                    setState(() {
                                      if(value){
                                        isAppBarVisible = false;
                                      }else{
                                        isAppBarVisible = true;
                                      }
                                    });
                                     return true;
                                }),
                              ],
                            ),
                          );
                        },
                      )
                    : Align(
                  alignment: Alignment.center,
                      child: Center(
                          child: largeText16(
                              context, 'There is no videos available',
                              fontSize: 18,textColor: AppColors.whiteColor)),
                    ),

              ],
            ),
          ),
        );
        // }

        return Container();
      }),
    );
  }

  Future<void> getData() async {
    await BlocProvider.of<LiveLikeIronMenCubit>(context)
        .getVideoDetail(videoId: widget.videoId.toString());
  }

  Future<void> _refreshPage() async {
    await getData();
  }
}
