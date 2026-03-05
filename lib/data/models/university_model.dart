class University {
  final String name;
  final List domains;
  final List webPages;

  University({
    required this.name,
    required this.domains,
    required this.webPages,
  });

  factory University.fromJson(Map<String, dynamic> json) {
    return University(
      name: json["name"],
      domains: json["domains"],
      webPages: json["web_pages"],
    );
  }
}