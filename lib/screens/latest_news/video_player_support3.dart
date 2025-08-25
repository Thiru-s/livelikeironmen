import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:live_like_iron_man_flutter/model/get_all_support_response.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class VideoPlayer extends StatefulWidget {
  final SupportVideoData videoDetail;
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


  @override
  void initState() {
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.portraitDown,
    //   DeviceOrientation.portraitUp,
    // ]);
    _controller = YoutubePlayerController(
      params: const YoutubePlayerParams(
        mute: false,
        showControls: true,
        showFullscreenButton: true,

      ),
    );

    _controller.cueVideoById(videoId: widget.videoDetail.videoId.toString()); // Manual Play

    //
    // _controller.onEnterFullscreen = () {
    //   // Handle enter fullscreen
    // };
    //
    // _controller.onExitFullscreen = () {
    //   // Handle exit fullscreen
    // };


    _controller.setFullScreenListener((value){
      // if(value){
      //   // SystemChrome.setPreferredOrientations([
      //   //   DeviceOrientation.landscapeLeft,
      //   //   DeviceOrientation.landscapeRight,
      //   // ]);
      //   _controller.toggleFullScreen(lock: false);
      //
      // }else{
      //   _controller.toggleFullScreen(lock: true);
      //   // SystemChrome.setPreferredOrientations([
      //   //   DeviceOrientation.landscapeLeft,
      //   //   DeviceOrientation.landscapeRight,
      //   // ]);
      // }
      //
      //
      // setState(() {
      //
      // });
    });

    if (_controller.value.fullScreenOption == const FullScreenOption(enabled: true)) {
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




    super.initState();
  }

  @override
  void dispose() {
    _controller.close();
    // Reset to default orientations
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      // DeviceOrientation.landscapeLeft,
      // DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }




  @override
  Widget build(BuildContext context) {
    // final ProgressBarColors? colors;
    final data = widget.videoDetail;
    return  YoutubePlayerScaffold(
      controller: _controller,
      aspectRatio: 16 / 9,
      builder: (context, player) {
        return Column(
          children: [
            player,
            Text('Youtube Player'),
          ],
        );
      },
    );
  }

  Future<void> _launchInAppWithBrowserOptions(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.inAppBrowserView,
      browserConfiguration: const BrowserConfiguration(/*showTitle: true*/),
    )) {
      throw Exception('Could not launch $url');
    }
  }
}
