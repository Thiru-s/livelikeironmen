import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:live_like_iron_man_flutter/model/get_video_detail_response.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_readmore.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayer2 extends StatefulWidget {
  final VideoDetail videoDetail;
  // final YoutubePlayerController controller;
  final bool Function(bool isFullScreenOn)? onFullScreenModePressed;

  const VideoPlayer2({
    super.key,
    required this.videoDetail,
    // required this.controller,
    this.onFullScreenModePressed,
  });

  @override
  State<VideoPlayer2> createState() => _VideoPlayer2State();
}

class _VideoPlayer2State extends State<VideoPlayer2> {
  bool? _isFullScreen = false;

   late YoutubePlayerController controller;

  @override
  void initState() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitDown,
      DeviceOrientation.portraitUp,
    ]);

    controller =   YoutubePlayerController(
      initialVideoId: widget.videoDetail.videoId.toString(),
      flags: const YoutubePlayerFlags(autoPlay: false),
    )..addListener(listener);

    super.initState();

  }

  void listener() {
    if (controller.value.isFullScreen) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      // SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      // SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }

    setState(() {
      _isFullScreen = controller.value.isFullScreen;
      if (widget.onFullScreenModePressed != null) {
        widget.onFullScreenModePressed!(_isFullScreen!);
      }
    });
  }

  @override
  void deactivate() {
    controller.pause();
    super.deactivate();
  }

  @override
  void dispose() {
    controller.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.videoDetail;
    return SafeArea(
      child: YoutubePlayerBuilder(
        player: YoutubePlayer(
          controller: controller,
          showVideoProgressIndicator: true,
          progressIndicatorColor: Colors.amber,
          progressColors: const ProgressBarColors(
            playedColor: Colors.amber,
            handleColor: Colors.amberAccent,
          ),
          // bottomActions: [
            // const SizedBox(width: 14.0),
            // CurrentPosition(),
            // const SizedBox(width: 8.0),
            // ProgressBar(isExpanded: true),
            // RemainingDuration(),
            // const PlaybackSpeedButton(),
          // ],
        ),
        builder: (context, player) {
          return SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                (_isFullScreen!=null && _isFullScreen!)?Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height-20,
                    child: player):player,
                const SizedBox(height: 15),
                // largeText16(context, data.title.toString(), maxLines: 3, fontWeight: FontWeight.w400, textColor: AppColors.whiteColor,
                ExpandableText(text:  data.description.toString()
                ),
                const SizedBox(height: 6),
                // Additional widgets can be added here
              ],
            ),
          );
        },
      ),
    );
  }
}
