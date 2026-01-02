class Movie {
  final String title;
  final String? poster;
  final String? year;
  final String? genre;
  final String? director;
  final String? plot;

  Movie({
    required this.title,
    this.poster,
    this.year,
    this.genre,
    this.director,
    this.plot,
  });

  factory Movie.fromMap(Map<String, dynamic> map) {
    return Movie(
      title: map['Title'] ?? 'Unknown',
      poster: map['Poster'],
      year: map['Year'],
      genre: map['Genre'],
      director: map['Director'],
      plot: map['Plot'],
    );
  }
}
