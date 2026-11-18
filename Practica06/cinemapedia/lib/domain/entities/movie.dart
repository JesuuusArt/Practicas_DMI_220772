enum MediaType {
  movie,
  tv;

  static MediaType fromString(String? value) {
    return value == 'tv' ? MediaType.tv : MediaType.movie;
  }
}

class Movie {
  final bool adult;
  final String backdropPath;
  final List<String> genreIds;
  final int id;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String posterPath;
  final DateTime? releaseDate;
  final String title;
  final bool video;
  final double voteAverage;
  final int voteCount;
  final MediaType mediaType;
  final String? certification;

  Movie({
    required this.adult,
    required this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.releaseDate,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
    this.mediaType = MediaType.movie,
    this.certification,
  });

  String get cacheKey => '${mediaType.name}:$id';

  Movie copyWith({
    String? overview,
    String? certification,
    MediaType? mediaType,
  }) =>
      Movie(
        adult: adult,
        backdropPath: backdropPath,
        genreIds: genreIds,
        id: id,
        originalLanguage: originalLanguage,
        originalTitle: originalTitle,
        overview: overview ?? this.overview,
        popularity: popularity,
        posterPath: posterPath,
        releaseDate: releaseDate,
        title: title,
        video: video,
        voteAverage: voteAverage,
        voteCount: voteCount,
        mediaType: mediaType ?? this.mediaType,
        certification: certification ?? this.certification,
      );

  Map<String, dynamic> toJson() => {
        'adult': adult,
        'backdropPath': backdropPath,
        'genreIds': genreIds,
        'id': id,
        'originalLanguage': originalLanguage,
        'originalTitle': originalTitle,
        'overview': overview,
        'popularity': popularity,
        'posterPath': posterPath,
        'releaseDate': releaseDate?.toIso8601String(),
        'title': title,
        'video': video,
        'voteAverage': voteAverage,
        'voteCount': voteCount,
        'mediaType': mediaType.name,
        'certification': certification,
      };

  factory Movie.fromJson(Map<String, dynamic> json) => Movie(
        adult: json['adult'] ?? false,
        backdropPath: json['backdropPath'] ?? '',
        genreIds: List<String>.from(json['genreIds'] ?? const []),
        id: json['id'] ?? 0,
        originalLanguage: json['originalLanguage'] ?? '',
        originalTitle: json['originalTitle'] ?? '',
        overview: json['overview'] ?? '',
        popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
        posterPath: json['posterPath'] ?? '',
        releaseDate: json['releaseDate'] != null
            ? DateTime.tryParse(json['releaseDate'].toString())
            : null,
        title: json['title'] ?? '',
        video: json['video'] ?? false,
        voteAverage: (json['voteAverage'] as num?)?.toDouble() ?? 0.0,
        voteCount: json['voteCount'] ?? 0,
        mediaType: MediaType.fromString(json['mediaType']?.toString()),
        certification: json['certification']?.toString(),
      );
}
