import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/get_all_support_response.dart';
import 'package:live_like_iron_man_flutter/screens/latest_news/video_player_support.dart';
import 'package:live_like_iron_man_flutter/screens/welcome/welcome.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../../utils/custom_widgets.dart';

class LatestNewsScreen extends StatefulWidget {
  final String title;
  final PersistentTabController tabController;

  const LatestNewsScreen({
    super.key,
    required this.title,
    required this.tabController,
  });

  @override
  State<LatestNewsScreen> createState() => _LatestNewsScreenState();
}

class _LatestNewsScreenState extends State<LatestNewsScreen> {
  List<SupportVideoData> videoList = [];
  List<YoutubePlayerController> _controllers = [];
  bool isAppBarVisible = true;

  @override
  void initState() {
    getData();
    super.initState();
    widget.tabController.addListener(_pauseAllVideosOnTabChange);
  }

  @override
  void dispose() {
    // Pause all video controllers when the screen is disposed
    for (var controller in _controllers) {
      controller.pause();
    }
    widget.tabController.removeListener(_pauseAllVideosOnTabChange);
    super.dispose();
  }

  void _pauseAllVideosOnTabChange() {
    // Pause all video controllers when the tab changes
    if (widget.tabController.index != 3) { // Assuming LatestNewsScreen is at index 3
      for (var controller in _controllers) {
        controller.pause();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF333333),
      appBar: isAppBarVisible
          ? CustomAppBar1(
        title: widget.title.toString(),
        onTap: () {
          for (var controller in _controllers) {
            if(controller!=null){
              controller.pause();
            }
          }
          pushWelcomePage(context);
        },
      )
          : null,
      body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
        listener: (context, state) {
          if (state.status == LiveLikeIronMenStatus.getSupportSuccess) {
            GetAllSupportResponse getAllSupportResponse =
            state.responseData?.response as GetAllSupportResponse;
            videoList.clear();
            _controllers.clear();
            if (getAllSupportResponse.data != null) {
              videoList.addAll(getAllSupportResponse.data!);
              // Initialize controllers for each video
              for (var video in videoList) {
                _controllers.add(YoutubePlayerController(
                  initialVideoId: video.videoId.toString(),
                  flags: const YoutubePlayerFlags(autoPlay: false),
                ));
              }
            }
          }

          if (state.status == LiveLikeIronMenStatus.getSupportError) {
            String message = state.errorData?.message ?? state.error ?? "";
            // showToast(context: context, message: message);
            if(message.toLowerCase() == AppConstants.yourAccountIsInactivated.toLowerCase()){
              AppConstants.moveToLoginScreen(context);
            }
          }
        },
        builder: (context, state) {
          if (state.status == LiveLikeIronMenStatus.getSupportLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.whiteColor,
              ),
            );
          }

          if (state.status == LiveLikeIronMenStatus.getSupportError) {
            return Container();
          }

          return RefreshIndicator(
            onRefresh: _refreshPage,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  videoList.isNotEmpty
                      ? ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: videoList.length,
                    itemBuilder: (context, index) {
                      final data = videoList[index];
                      final controller = _controllers[index];
                      return Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          children: [
                            VideoPlayer(
                              videoDetail: data,
                              controller: controller,
                              onFullScreenModePressed: (value) {
                                setState(() {
                                  isAppBarVisible = !value;
                                });
                                return true;
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  )
                      : SizedBox(
                    height: MediaQuery.of(context).size.height-120,
                    child: Center(child: largeText16(context,
                        'There are no videos available',
                        fontSize: 18,
                        textColor: AppColors.whiteColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> getData() async {
    AppConstants.isInternetConnected().then((value)async{
      if(value){
        await BlocProvider.of<LiveLikeIronMenCubit>(context).getSupportVideo();
      }else{
        showToast(message: Strings.noInternetConnection);
      }
    });
  }

  Future<void> _refreshPage() async {
    await getData();
  }

  void pushWelcomePage(BuildContext context) {
    while (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }

    pushScreen(
      context,
      screen: const Welcome(),
      pageTransitionAnimation: PageTransitionAnimation.cupertino,
    );
  }
}
