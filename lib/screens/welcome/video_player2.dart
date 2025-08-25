import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:live_like_iron_man_flutter/model/get_video_detail_response.dart';

// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class VideoPlayer extends StatefulWidget {
  final VideoDetail videoDetail;
  final bool Function(bool isFullScreenOn)? onFullScreenModePressed;

  const VideoPlayer(
      {super.key, required this.videoDetail, this.onFullScreenModePressed});

  @override
  State<VideoPlayer> createState() => _VideoPlayerState();
}

class _VideoPlayerState extends State<VideoPlayer> {
  // late YoutubePlayerController _controller;
  // late PlayerState _playerState;
  // bool? _isFullScreen = false;
  // final VideoControllerManager _controllerManager = VideoControllerManager();
  late YoutubePlayerController _controller;
  bool? _isFullScreen = false;

  @override
  void initState() {
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.portraitDown,
    //   DeviceOrientation.portraitUp,
    // ]);
    _controller = YoutubePlayerController(
      params: const YoutubePlayerParams(
        mute: false,
        // showControls: true,
        showFullscreenButton: true,
      ),
    );

    _controller.listen((value) {
      // if(value.fullScreenOption.enabled){
      //   // setState(() {
      //   // SystemChrome.setPreferredOrientations([
      //   //   DeviceOrientation.landscapeLeft,
      //   //   DeviceOrientation.landscapeRight,
      //   // ]);
      //   // SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
      //   SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
      //
      //   _isFullScreen = value.fullScreenOption == const FullScreenOption(enabled: true);
      //     // widget.onFullScreenModePressed!(_isFullScreen!);
      //     widget.onFullScreenModePressed!(true);
      //     print("_isFullScreen1 = $_isFullScreen");
      //   // });
      // }else{
      //   SystemChrome.setPreferredOrientations([
      //     DeviceOrientation.portraitUp,
      //     DeviceOrientation.portraitDown,
      //   ]);
      //   // SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      //   SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
      //  }
      // _isFullScreen = value.fullScreenOption.enabled;
      // print("_isFullScreenEnable = $_isFullScreen");

      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

      widget.onFullScreenModePressed!(value.fullScreenOption.enabled);

      // setState(() {
      //
      // });
    });

    _controller.cueVideoById(
        videoId: widget.videoDetail.videoId.toString()); // Manual Play

    super.initState();
  }

  void listener() {
    // if (_isPlayerReady && mounted && !_controller.value.isFullScreen) {
    //   setState(() {
    //     _playerState = _controller.value.playerState;
    //     _videoMetaData = _controller.metadata;
    //   });
    // }
    // if (_controller.value.isFullScreen) {
    //   SystemChrome.setPreferredOrientations([
    //     DeviceOrientation.landscapeLeft,
    //     DeviceOrientation.landscapeRight,
    //   ]);
    //   SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    //
    // } else {
    //   SystemChrome.setPreferredOrientations([
    //     DeviceOrientation.portraitUp,
    //     DeviceOrientation.portraitDown,
    //   ]);
    //   SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    //
    // }

    // if (_controller.value.fullScreenOption == const FullScreenOption(enabled: true)) {
    //   SystemChrome.setPreferredOrientations([
    //     DeviceOrientation.landscapeLeft,
    //     DeviceOrientation.landscapeRight,
    //   ]);
    //   SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    //
    // } else {
    //   SystemChrome.setPreferredOrientations([
    //     DeviceOrientation.portraitUp,
    //     DeviceOrientation.portraitDown,
    //   ]);
    //   SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    //
    // }
    //
    // setState(() {
    //   _isFullScreen = _controller.value.fullScreenOption == const FullScreenOption(enabled: true);
    //   widget.onFullScreenModePressed!(_isFullScreen!);
    // });

    // if (_controller.value.isPlaying) {
    //   _controllerManager.setActiveController(_controller);
    // }
  }

  @override
  void deactivate() {
    // Pauses video while navigating to next page.
    // _controller.pause();
    super.deactivate();
  }

  @override
  void dispose() {
    // _controller.dispose();
    // Reset to default orientations
    // SystemChrome.setPreferredOrientations([
    //     DeviceOrientation.portraitUp,
    //     DeviceOrientation.portraitDown,
    //     DeviceOrientation.landscapeLeft,
    //     DeviceOrientation.landscapeRight,
    //   ]);

    // _idController.dispose();
    // _seekToController.dispose();
    _controller.close();
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.portraitUp,
    //   DeviceOrientation.portraitDown,
    //   // DeviceOrientation.landscapeLeft,
    //   // DeviceOrientation.landscapeRight,
    // ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.videoDetail;
    // return SafeArea(
    //   child: YoutubePlayerBuilder(
    //       player: YoutubePlayer(
    //         controller: _controller,
    //         showVideoProgressIndicator: true,
    //         progressIndicatorColor: Colors.amber,
    //         progressColors: const ProgressBarColors(
    //           playedColor: Colors.amber,
    //           handleColor: Colors.amberAccent,
    //         ),
    //         onReady: () {
    //           _controller.addListener(listener);
    //         },
    //       ),
    //       builder: (context, player) {
    //         return Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             // some widgets
    //             player,
    //             // const SizedBox(height: 15,),
    //             // largeText16(context,data.description.toString(),maxLines: 3,fontWeight: FontWeight.w400,
    //             // textColor: AppColors.whiteColor)
    //             //some other widgets
    //           ],
    //         );
    //       }),
    //   // child: Container(
    //   //     height: 80,
    //   //     child: AppinoVideoPlayer(url: data.videoUrl.toString())),
    // );
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop){
       print("can pop called");
       widget.onFullScreenModePressed!(false);
      },
      child: YoutubePlayerScaffold(
        controller: _controller,
        aspectRatio: 16 / 9,
        // defaultOrientations: const [
        //   DeviceOrientation.portraitUp,
        //   DeviceOrientation.portraitDown,
        //   DeviceOrientation.landscapeLeft,
        //   DeviceOrientation.landscapeRight,
        // ],
        builder: (context, player) {
          return Column(
            children: [
              player,
              // Text('Youtube Player'),
            ],
          );
        },
      ),
    );
  }
}
