class Quote {
  final String text;
  final String author;
  final String textEn;
  final String authorEn;

  Quote({
    required this.text,
    required this.author,
    required this.textEn,
    required this.authorEn,
  });

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      text: json['text'] as String,
      author: json['author'] as String,
      textEn: json['textEn'] as String,
      authorEn: json['authorEn'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'author': author,
      'textEn': textEn,
      'authorEn': authorEn,
    };
  }
}







