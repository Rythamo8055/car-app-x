import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_app_x/features/video_feed/models/video_thumb.dart';
import 'package:car_app_x/features/video_feed/view/video_details_screen.dart';
import 'package:car_app_x/core/animations/adaptive_offset_effect.dart';
import 'package:car_app_x/core/animations/scroll_entry_effect_wrapper.dart';

class VideoThumbItem extends StatelessWidget {
  final VideoThumb video;
  final ScrollDirection scrollDirection;

  const VideoThumbItem({
    super.key,
    required this.video,
    required this.scrollDirection,
  });

  @override
  Widget build(BuildContext context) {
    return ScrollEntryEffectWrapper(
      scrollDirection: scrollDirection,
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(
            PageRouteBuilder(
              transitionDuration: const Duration(milliseconds: 600),
              reverseTransitionDuration: const Duration(milliseconds: 400),
              pageBuilder: (context, animation, secondaryAnimation) {
                return FadeTransition(
                  opacity: animation,
                  child: VideoDetailsScreen(video: video),
                );
              },
            ),
          );
        },
        child: Container(
          height: 220,
          margin: const EdgeInsets.only(bottom: 24, left: 16, right: 16),
          child: Stack(
            children: [
              // Image Container using Hero
              Positioned.fill(
                child: Hero(
                  tag: '${video.id}_video_container',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: AdaptiveOffsetEffect(
                      width: MediaQuery.of(context).size.width,
                      height: 250,
                      offsetMultiplier: 0.3,
                      child: CachedNetworkImage(
                        imageUrl: video.thumbnailUrl,
                        fit: BoxFit.cover,
                        errorWidget: (context, error, stackTrace) => 
                          Container(color: Colors.grey[900]),
                      ),
                    ),
                  ),
                ),
              ),

              // Gradient Overlay
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withValues(alpha: 0.7),
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.7),
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
              ),

              // Play Icon
              Center(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),

              // Text details
              Positioned(
                bottom: 20,
                left: 20,
                right: 20,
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
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          video.author,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 14,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            video.duration,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
