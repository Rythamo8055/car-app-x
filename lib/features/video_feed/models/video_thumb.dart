class VideoThumb {
  final String id;
  final String title;
  final String duration;
  final String author;
  final String videoUrl;
  final String thumbnailUrl;

  const VideoThumb({
    required this.id,
    required this.title,
    required this.duration,
    required this.author,
    required this.videoUrl,
    required this.thumbnailUrl,
  });
}

final List<VideoThumb> mockVideos = [
  const VideoThumb(
    id: 'v1',
    title: 'Exotic Run',
    duration: '0:15',
    author: 'AutoVision',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
    thumbnailUrl: 'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?auto=format&fit=crop&q=80&w=800',
  ),
  const VideoThumb(
    id: 'v2',
    title: 'City Escape',
    duration: '0:15',
    author: 'AutoVision',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
    thumbnailUrl: 'https://images.unsplash.com/photo-1503376712344-984bb3583162?auto=format&fit=crop&q=80&w=800',
  ),
  const VideoThumb(
    id: 'v3',
    title: 'Joyride',
    duration: '0:40',
    author: 'Cinematics',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
    thumbnailUrl: 'https://images.unsplash.com/photo-1555215695-3004980ad54e?auto=format&fit=crop&q=80&w=800',
  ),
  const VideoThumb(
    id: 'v4',
    title: 'Desert Meltdown',
    duration: '0:15',
    author: 'Cinematics',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4',
    thumbnailUrl: 'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?auto=format&fit=crop&q=80&w=800',
  ),
  const VideoThumb(
    id: 'v5',
    title: 'Bullrun Drive',
    duration: '1:00',
    author: 'TopGear Media',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/WeAreGoingOnBullrun.mp4',
    thumbnailUrl: 'https://images.unsplash.com/photo-1583121274602-3e2820c69888?auto=format&fit=crop&q=80&w=800',
  ),
];
