import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:live_like_iron_man_flutter/model/get_all_support_response.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_readmore.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayer extends StatefulWidget {
  final SupportVideoData videoDetail;
  final YoutubePlayerController controller;
  final bool Function(bool isFullScreenOn)? onFullScreenModePressed;

  const VideoPlayer({
    super.key,
    required this.videoDetail,
    required this.controller,
    this.onFullScreenModePressed,
  });

  @override
  State<VideoPlayer> createState() => _VideoPlayerState();
}

class _VideoPlayerState extends State<VideoPlayer> {
  bool? _isFullScreen = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitDown,
      DeviceOrientation.portraitUp,
    ]);

    widget.controller.addListener(listener);
  }

  void listener() {
    if (widget.controller.value.isFullScreen) {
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
      _isFullScreen = widget.controller.value.isFullScreen;
      if (widget.onFullScreenModePressed != null) {
        widget.onFullScreenModePressed!(_isFullScreen!);
      }
    });
  }

  @override
  void deactivate() {
    widget.controller.pause();
    super.deactivate();
  }

  @override
  void dispose() {
    widget.controller.dispose();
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
          controller: widget.controller,
          showVideoProgressIndicator: true,
          progressIndicatorColor: Colors.amber,
          progressColors: const ProgressBarColors(
            playedColor: Colors.amber,
            handleColor: Colors.amberAccent,
          ),
          bottomActions: [
            const SizedBox(width: 14.0),
            CurrentPosition(),
            const SizedBox(width: 8.0),
            ProgressBar(isExpanded: true),
            RemainingDuration(),
            const PlaybackSpeedButton(),
          ],
        ),
        builder: (context, player) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              player,
              const SizedBox(height: 15),
              // largeText16(context, data.title.toString(), maxLines: 3, fontWeight: FontWeight.w400, textColor: AppColors.whiteColor,
              ExpandableText(text:  data.title.toString()
              ),
              const SizedBox(height: 6),
              // Additional widgets can be added here
            ],
          );
        },
      ),
    );
  }
}
