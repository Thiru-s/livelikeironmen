import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:live_like_iron_man_flutter/model/get_video_detail_response.dart';
import 'package:live_like_iron_man_flutter/utils/custom_readmore.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayer extends StatefulWidget {
  final VideoDetail videoDetail;
  final bool Function(bool isFullScreenOn)? onFullScreenModePressed;
  const VideoPlayer({super.key,required this.videoDetail,this.onFullScreenModePressed});

  @override
  State<VideoPlayer> createState() => _VideoPlayerState();
}

class _VideoPlayerState extends State<VideoPlayer> {
  late YoutubePlayerController _controller;
  late PlayerState _playerState;
  bool? _isFullScreen = false;
  // final VideoControllerManager _controllerManager = VideoControllerManager();

  @override
  void initState() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitDown,
      DeviceOrientation.portraitUp,
    ]);
    _controller = YoutubePlayerController(
      // initialVideoId: 'iLnmTe5Q2Qw',
      // initialVideoId: widget.videoDetail.videoId.toString(),
      initialVideoId: widget.videoDetail.videoId.toString(),
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        // mute: false,
       // showLiveFullscreenButton: false
      ),
    );

    super.initState();
  }

  void listener() {
    // if (_isPlayerReady && mounted && !_controller.value.isFullScreen) {
    //   setState(() {
    //     _playerState = _controller.value.playerState;
    //     _videoMetaData = _controller.metadata;
    //   });
    // }
    if (_controller.value.isFullScreen) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    } else {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }

    setState(() {
      _isFullScreen = _controller.value.isFullScreen;
      widget.onFullScreenModePressed!(_isFullScreen!);
    });

    // if (_controller.value.isPlaying) {
    //   _controllerManager.setActiveController(_controller);
    // }

  }

  @override
  void deactivate() {
    // Pauses video while navigating to next page.
    _controller.pause();
    super.deactivate();
  }

  @override
  void dispose() {
      _controller.dispose();
      // Reset to default orientations
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      super.dispose();


    _controller.dispose();
    // _idController.dispose();
    // _seekToController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final data = widget.videoDetail;
    return SafeArea(
      child: Container(
        child: Align(
          alignment: Alignment.center,
          child: FittedBox(
            fit: BoxFit.fill,
            child: YoutubePlayerBuilder(
                player: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.amber,
                  progressColors: const ProgressBarColors(
                    playedColor: Colors.amber,
                    handleColor: Colors.amberAccent,
                  ),
                  onReady: () {
                    _controller.addListener(listener);
                  },
                  bottomActions: [
                    CurrentPosition(),
                    ProgressBar(isExpanded: true),
                    // TotalDuration(),
                    FullScreenButton()
                  ],
                ),
                builder: (context, player) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // some widgets
                      player,
                      const SizedBox(height: 15,),
                      // largeText16(context,data.description.toString(),maxLines: 3,fontWeight: FontWeight.w400,
                      ExpandableText(text:data.description.toString()),
                      // ExpandableText(text:data.description.toString())                //some other widgets
                    ],
                  );
                }),
          ),
        ),
      ),
      // child: Container(
      //     height: 80,
      //     child: AppinoVideoPlayer(url: data.videoUrl.toString())),
    );
  }
}
