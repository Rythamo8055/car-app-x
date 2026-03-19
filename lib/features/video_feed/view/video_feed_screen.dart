import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:car_app_x/features/video_feed/models/video_thumb.dart';
import 'package:car_app_x/features/video_feed/widgets/video_thumb_item.dart';

class VideoFeedScreen extends StatefulWidget {
  const VideoFeedScreen({super.key});

  @override
  State<VideoFeedScreen> createState() => _VideoFeedScreenState();
}

class _VideoFeedScreenState extends State<VideoFeedScreen> {
  final ValueNotifier<ScrollDirection> _scrollDirectionNotifier =
      ValueNotifier<ScrollDirection>(ScrollDirection.idle);

  @override
  void dispose() {
    _scrollDirectionNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: NotificationListener<UserScrollNotification>(
        onNotification: (notification) {
          _scrollDirectionNotifier.value = notification.direction;
          return true;
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.black,
              pinned: true,
              expandedHeight: 120,
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: const EdgeInsets.only(left: 24, bottom: 16),
                title: const Text(
                  'CINEMATICS',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                    fontSize: 24,
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 16, bottom: 120),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final video = mockVideos[index];
                    return ValueListenableBuilder<ScrollDirection>(
                      valueListenable: _scrollDirectionNotifier,
                      builder: (context, direction, child) {
                        return VideoThumbItem(
                          video: video,
                          scrollDirection: direction,
                        );
                      },
                    );
                  },
                  childCount: mockVideos.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
