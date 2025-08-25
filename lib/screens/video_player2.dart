import 'dart:developer';

import 'package:appinio_video_player/appinio_video_player.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class AppinoVideoPlayer extends StatefulWidget {
  final String url;
  const AppinoVideoPlayer({
    Key? key,
    required this.url
  }) : super(key: key);

  @override
  State<AppinoVideoPlayer> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<AppinoVideoPlayer> {
  late VideoPlayerController _videoPlayerController;

  late CustomVideoPlayerController _customVideoPlayerController;

  final CustomVideoPlayerSettings _customVideoPlayerSettings =
  const CustomVideoPlayerSettings(
    playOnlyOnce: false,
    deviceOrientationsAfterFullscreen: [DeviceOrientation.portraitUp],
  );

  @override
  void initState() {
    super.initState();

    // _videoPlayerController = VideoPlayerController.network(
    //   widget.url.replaceAll(' ', '%20'),
    // )..initialize().then((value) => setState(() {}));
    _videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(widget.url.replaceAll(' ', '%20')),
    )..initialize().then((value) => setState(() {}));
    _customVideoPlayerController = CustomVideoPlayerController(
      context: context,
      videoPlayerController: _videoPlayerController,
      customVideoPlayerSettings: _customVideoPlayerSettings,
      /*additionalVideoSources: {
        "240p": _videoPlayerController2,
        "480p": _videoPlayerController3,
        "720p": _videoPlayerController,
      },*/
    );

    _videoPlayerController.addListener(() {
      setState(() {
        if (!_videoPlayerController.value.isPlaying /*&& _videoPlayerController.value..initialized &&*/
            /*(_videoPlayerController.value.duration ==_videoPlayerController.value.position)*/) { //checking the duration and position every time
          //Video Completed//
          // code here to show reply button//
          log("video player = paused or not playing");
          WakelockPlus.disable();
        }

        if(_videoPlayerController.value.isPlaying){
          log("video player = playing");
          WakelockPlus.enable();
        }
      }
      );

    });
  }

  @override
  void dispose() {
    _customVideoPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _videoPlayerController.value.isInitialized
    ? AspectRatio(
      aspectRatio: _videoPlayerController.value.aspectRatio,
      child: CustomVideoPlayer(
        customVideoPlayerController: _customVideoPlayerController,
      ),
    )
    : SizedBox(
        height: MediaQuery.of(context).size.height * 0.3,
        width: MediaQuery.of(context).size.width,
        child: const Center(child: CupertinoActivityIndicator())
    );
  }
}