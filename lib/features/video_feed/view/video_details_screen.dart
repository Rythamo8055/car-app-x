import 'package:flutter/material.dart';
import 'package:car_app_x/features/video_feed/models/video_thumb.dart';
import 'package:car_app_x/features/video_feed/widgets/video_player_item.dart';
import 'package:car_app_x/core/animations/fade_in_effect.dart';

class VideoDetailsScreen extends StatelessWidget {
  final VideoThumb video;

  const VideoDetailsScreen({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: FadeInEffect(
          intervalStart: 0.1,
          child: IconButton(
            icon: const Icon(Icons.close, color: Colors.white, size: 30),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ),
      body: Stack(
        children: [
          // Video Player Area
          Hero(
            tag: '${video.id}_video_container',
            child: VideoPlayerItem(
              videoUrl: video.videoUrl,
              isVisible: true,
            ),
          ),

          // Title overlay
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: FadeInEffect(
              intervalStart: 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Hero(
                    tag: '${video.id}_title',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(
                        video.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'By ${video.author}',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
