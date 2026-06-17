class BasicsPost {
  final String title;
  final String excerpt;
  final String link;
  final String date;

  BasicsPost({
    required this.title,
    required this.excerpt,
    required this.link,
    required this.date,
  });

  static String _stripHtml(String html) {
    return html
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&hellip;', '…')
        .replaceAll('&amp;', '&')
        .trim();
  }

  factory BasicsPost.fromJson(Map<String, dynamic> json) {
    return BasicsPost(
      title: _stripHtml(json['title']?['rendered'] ?? ''),
      excerpt: _stripHtml(json['excerpt']?['rendered'] ?? ''),
      link: json['link'] ?? '',
      date: json['date'] ?? '',
    );
  }
}
