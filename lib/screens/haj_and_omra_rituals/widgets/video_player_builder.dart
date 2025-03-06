import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:video_player/video_player.dart';

class VideoBuilder extends StatefulWidget {
  final String url;
  final bool autoPlay;
  final bool pauseVideo;

  const VideoBuilder({
    super.key,
    required this.url,
    required this.autoPlay,
    required this.pauseVideo,
  });

  @override
  State<VideoBuilder> createState() => VideoBuilderState();
}

class VideoBuilderState extends State<VideoBuilder> {
  late VideoPlayerController _controller;
  late ChewieController _chewieController;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.url),
    );
    _controller.initialize().then((value) {
      setState(() {
        if (widget.autoPlay) {
          _controller.play();
        }
      });
    });
    _chewieController = ChewieController(
      videoPlayerController: _controller,
      deviceOrientationsAfterFullScreen: [DeviceOrientation.portraitUp],
    );
  }

  @override
  void didUpdateWidget(covariant VideoBuilder oldWidget) {
    if (widget.pauseVideo != oldWidget.pauseVideo) {
      print("wasdasdasd::: ${widget.pauseVideo}");
      _chewieController.pause();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.5,
      child: Builder(
        builder: (context) {
          if (_controller.value.isInitialized) {
            return Chewie(
              controller: _chewieController,
            );
          } else {
            return context.loaders.circular();
          }
        },
      ),
    );
  }
}
