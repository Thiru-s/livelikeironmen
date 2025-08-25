import 'package:flutter/material.dart';
import 'package:live_like_iron_man_flutter/model/get_all_support_response.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';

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
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;

  @override
  void initState() {
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.portraitDown,
    //   DeviceOrientation.portraitUp,
    // ]);
    _initializePlayer();

    super.initState();
  }

  Future<void> _initializePlayer() async {
    _videoPlayerController = VideoPlayerController.networkUrl(
      // Uri.parse(widget.videoDetail.videoUrl.toString()
      //   Uri.parse(widget.videoDetail.videoUrl!)
      //   Uri.parse('https://www.rmp-streaming.com/media/big-buck-bunny-360p.mp4'),
        Uri.parse('https://www.youtube.com/watch?v=3WLF3cwXfGc&list=PLVmzv2RTGVDEoGci2AR5jKbP9DcAlYfEy&index=3'),
    );
    await Future.wait([
      _videoPlayerController.initialize(),
    ]);
    _createChewieController();
    // if(widget.videoDetail!=null && widget.videoDetail.videoUrl!=null && widget.videoDetail.videoUrl!.isNotEmpty){
      // _videoPlayerController = VideoPlayerController.networkUrl(
      //   Uri.parse(widget.videoDetail.videoUrl.toString()
      //   // Uri.parse(widget.videoDetail.videoUrl.toString()
      //   // Uri.parse('https://www.rmp-streaming.com/media/big-buck-bunny-360p.mp4'
      //   ),
      // );
      // await Future.wait([
      //   _videoPlayerController.initialize(),
      // ]);
      // _createChewieController();
    // }

    setState(() {});
  }

  void _createChewieController() {
    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController,
      autoPlay: false,
      looping: false,
      errorBuilder: (context, errorMessage) {
        return Center(
          child: Text(
            errorMessage,
            style: TextStyle(color: Colors.white),
          ),
        );
      },
    );
  }

  @override
  void deactivate() {
    // Pauses video while navigating to next page.
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
    super.deactivate();
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();

    // _controller.dispose();
    // _idController.dispose();
    // _seekToController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final ProgressBarColors? colors;
    final data = widget.videoDetail;
    return  SizedBox(
      height: 300,
      child: Center(
        child: _chewieController != null &&
            _chewieController!.videoPlayerController.value.isInitialized
            ? Chewie(
          controller: _chewieController!,
        )
            : const CircularProgressIndicator(),
      ),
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
