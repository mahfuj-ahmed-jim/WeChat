import 'package:cached_video_player_plus/cached_video_player_plus.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart' as video_player;

class VideoPlayer extends StatefulWidget {
  final String videoUrl;
  const VideoPlayer({
    Key? key,
    required this.videoUrl,
  }) : super(key: key);

  @override
  State<VideoPlayer> createState() => _VideoPlayerState();
}

class _VideoPlayerState extends State<VideoPlayer> {
  late CachedVideoPlayerPlus videoPlayerPlus;
  bool isPlay = false;
  double aspectRatio = 16 / 9;

  @override
  void initState() {
    super.initState();
    videoPlayerPlus =
        CachedVideoPlayerPlus.networkUrl(Uri.parse(widget.videoUrl));
    videoPlayerPlus.initialize().then((value) {
      videoPlayerPlus.controller.setVolume(1);
      setState(() {
        aspectRatio = videoPlayerPlus.controller.value.aspectRatio;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    videoPlayerPlus.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: video_player.VideoPlayer(videoPlayerPlus.controller)
          ),
          Align(
            alignment: Alignment.center,
            child: IconButton(
              onPressed: () {
                if (isPlay) {
                  videoPlayerPlus.controller.pause();
                } else {
                  videoPlayerPlus.controller.play();
                }
                setState(() {
                  isPlay = !isPlay;
                });
              },
              icon: Icon(
                isPlay ? Icons.pause_circle : Icons.play_circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
