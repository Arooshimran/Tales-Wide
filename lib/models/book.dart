class Book {
  final String title;
  final String author;
  final String? coverUrl;
  final String? description;
  final String? isbn;
  final String? publishYear;
  final String? publisher;
  final String? language;

  Book({
    required this.title,
    required this.author,
    this.coverUrl,
    this.description,
    this.isbn,
    this.publishYear,
    this.publisher,
    this.language,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] ?? 'Unknown',
      author: json['author_name'] != null ? json['author_name'][0] : 'Unknown Author',
      coverUrl: json['cover_i'] != null
          ? 'https://covers.openlibrary.org/b/id/${json['cover_i']}-L.jpg'
          : null,
      description: json['first_sentence'] != null ? json['first_sentence'][0] : 'No description available.',
      isbn: json['isbn'] != null ? json['isbn'][0] : null,
      publishYear: json['publish_year'] != null ? json['publish_year'][0].toString() : 'Unknown Year',
      publisher: json['publisher'] != null ? json['publisher'][0] : 'Unknown Publisher',
      language: json['language'] != null ? json['language'][0] : 'Unknown Language',
    );
  }
}
