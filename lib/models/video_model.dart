class VideoModel {
  final String videoId;
  final String title;
  final String thumbnail;
  final String channelName;

  VideoModel({
    required this.videoId,
    required this.title,
    required this.thumbnail,
    required this.channelName,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'] ?? {};
    final snippet = json['snippet'] ?? {};
    final thumbnails = snippet['thumbnails'] ?? {};
    final medium = thumbnails['medium'] ?? {};
    final high = thumbnails['high'] ?? {};
    final defaultThumb = thumbnails['default'] ?? {};

    return VideoModel(
      videoId: id['videoId']?.toString() ?? '',
      title: snippet['title']?.toString() ?? '',
      thumbnail:
          medium['url']?.toString() ??
          high['url']?.toString() ??
          defaultThumb['url']?.toString() ??
          '',
      channelName: snippet['channelTitle']?.toString() ?? '',
    );
  }
}
