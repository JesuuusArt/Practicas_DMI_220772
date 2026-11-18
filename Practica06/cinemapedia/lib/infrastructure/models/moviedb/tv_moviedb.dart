import 'package:cinemapedia/infrastructure/models/moviedb/movie_details.dart';

class TvDbResponse {
  final int page;
  final List<TvMovieDB> results;
  final int totalPages;
  final int totalResults;

  TvDbResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory TvDbResponse.fromJson(Map<String, dynamic> json) => TvDbResponse(
        page: json["page"] ?? 1,
        results: List<TvMovieDB>.from(
          (json["results"] as List<dynamic>? ?? []).map((x) => TvMovieDB.fromJson(x)),
        ),
        totalPages: json["total_pages"] ?? 1,
        totalResults: json["total_results"] ?? 0,
      );
}

class TvMovieDB {
  final bool adult;
  final String backdropPath;
  final List<int> genreIds;
  final int id;
  final String originalLanguage;
  final String originalName;
  final String overview;
  final double popularity;
  final String posterPath;
  final DateTime? firstAirDate;
  final String name;
  final double voteAverage;
  final int voteCount;

  TvMovieDB({
    required this.adult,
    required this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalName,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.firstAirDate,
    required this.name,
    required this.voteAverage,
    required this.voteCount,
  });

  factory TvMovieDB.fromJson(Map<String, dynamic> json) => TvMovieDB(
        adult: json["adult"] ?? false,
        backdropPath: json["backdrop_path"] ?? '',
        genreIds: List<int>.from((json["genre_ids"] as List<dynamic>? ?? []).map((x) => x as int)),
        id: json["id"],
        originalLanguage: json["original_language"] ?? '',
        originalName: json["original_name"] ?? '',
        overview: json["overview"] ?? '',
        popularity: (json["popularity"] as num?)?.toDouble() ?? 0.0,
        posterPath: json["poster_path"] ?? '',
        firstAirDate: json["first_air_date"] != null && json["first_air_date"].toString().isNotEmpty
            ? DateTime.tryParse(json["first_air_date"].toString())
            : null,
        name: json["name"] ?? 'No Title',
        voteAverage: (json["vote_average"] as num?)?.toDouble() ?? 0.0,
        voteCount: json["vote_count"] ?? 0,
      );
}

class TvDetails {
  final bool adult;
  final String backdropPath;
  final List<Genre> genres;
  final int id;
  final String originalLanguage;
  final String originalName;
  final String overview;
  final double popularity;
  final String posterPath;
  final DateTime? firstAirDate;
  final String name;
  final double voteAverage;
  final int voteCount;

  TvDetails({
    required this.adult,
    required this.backdropPath,
    required this.genres,
    required this.id,
    required this.originalLanguage,
    required this.originalName,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.firstAirDate,
    required this.name,
    required this.voteAverage,
    required this.voteCount,
  });

  factory TvDetails.fromJson(Map<String, dynamic> json) => TvDetails(
        adult: json["adult"] ?? false,
        backdropPath: json["backdrop_path"] ?? '',
        genres: List<Genre>.from((json["genres"] as List<dynamic>? ?? []).map((x) => Genre.fromJson(x))),
        id: json["id"],
        originalLanguage: json["original_language"] ?? '',
        originalName: json["original_name"] ?? '',
        overview: json["overview"] ?? '',
        popularity: (json["popularity"] as num?)?.toDouble() ?? 0.0,
        posterPath: json["poster_path"] ?? '',
        firstAirDate: json["first_air_date"] != null && json["first_air_date"].toString().isNotEmpty
            ? DateTime.tryParse(json["first_air_date"].toString())
            : null,
        name: json["name"] ?? '',
        voteAverage: (json["vote_average"] as num?)?.toDouble() ?? 0.0,
        voteCount: json["vote_count"] ?? 0,
      );
}
