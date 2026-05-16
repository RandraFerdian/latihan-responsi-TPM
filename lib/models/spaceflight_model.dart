class SpaceflightItem {
  final int id;
  final String title;
  final String url;
  final String imageUrl;
  final String newsSite;
  final String summary;
  final String publishedAt;

  SpaceflightItem({
    required this.id,
    required this.title,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.publishedAt,
  });

  // Factory method untuk mengubah JSON ke dalam bentuk Object Model
  factory SpaceflightItem.fromJson(Map<String, dynamic> json) {
    return SpaceflightItem(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'No Title',
      url: json['url'] ?? '',
      imageUrl: json['image_url'] ?? '',
      newsSite: json['news_site'] ?? 'Unknown Source',
      summary: json['summary'] ?? 'No Summary Available',
      // Bisa diformat lebih lanjut, tapi sementara kita simpan sebagai String
      publishedAt: json['published_at'] ?? '',
    );
  }
}
