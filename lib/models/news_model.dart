class News {
  final String id;
  final String title;
  final String summary;
  final String imageUrl;
  final DateTime publishDate;

  News({
    required this.id,
    required this.title,
    required this.summary,
    required this.imageUrl,
    required this.publishDate,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'].toString(),
      title: json['title'],
      summary: json['summary'],
      imageUrl: json['image_url'] ?? '',
      publishDate: DateTime.parse(json['publish_date']),
    );
  }
}