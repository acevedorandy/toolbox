class WordpressPost {
  final String title;
  final String excerpt;
  final String link;

  WordpressPost({
    required this.title,
    required this.excerpt,
    required this.link,
  });

  factory WordpressPost.fromJson(Map<String, dynamic> json) {
    return WordpressPost(
      title: json["title"]["rendered"],
      excerpt: json["excerpt"]["rendered"],
      link: json["link"],
    );
  }
}