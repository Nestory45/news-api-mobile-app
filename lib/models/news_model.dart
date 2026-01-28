class NewsModel {
  final String title;
  final String description;
  final String imageUrl;
  final String source;
  final String publishedAt;

  NewsModel({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.source,
    required this.publishedAt,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      title: json['title'] ?? 'No title',
      description: json['description'] ?? 'No description',
      imageUrl: json['urlToImage'] ?? 'not found',
      source: json['source']['name'] ?? 'Unknown',
      publishedAt: json['publishedAt'] ?? '',
    );
  }
}
