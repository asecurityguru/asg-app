class NewsItem {
  final String title;
  final String link;
  final String summary;
  final String source;
  final String? published;

  NewsItem({
    required this.title,
    required this.link,
    required this.summary,
    required this.source,
    this.published,
  });

  factory NewsItem.fromJson(Map<String, dynamic> json) {
    return NewsItem(
      title: json['title'] ?? '',
      link: json['link'] ?? '',
      summary: json['summary'] ?? '',
      source: json['source'] ?? '',
      published: json['published'],
    );
  }
}
