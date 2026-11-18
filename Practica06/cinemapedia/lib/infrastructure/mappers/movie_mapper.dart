import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/movie_details.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/movie_moviedb.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/tv_moviedb.dart';

class MovieMapper {
  static String _imageUrl(String path, {String size = 'w500'}) {
    if (path.isEmpty) return '';
    return 'https://image.tmdb.org/t/p/$size$path';
  }

  static Movie movieDBToEntity(MovieMovieDB moviedb) => Movie(
        adult: moviedb.adult,
        backdropPath: _imageUrl(moviedb.backdropPath, size: 'w780'),
        genreIds: moviedb.genreIds.map((e) => e.toString()).toList(),
        id: moviedb.id,
        originalLanguage: moviedb.originalLanguage,
        originalTitle: moviedb.originalTitle,
        overview: moviedb.overview,
        popularity: moviedb.popularity,
        posterPath: _imageUrl(moviedb.posterPath),
        releaseDate: moviedb.releaseDate,
        title: moviedb.title,
        video: moviedb.video,
        voteAverage: moviedb.voteAverage,
        voteCount: moviedb.voteCount,
        mediaType: MediaType.movie,
      );

  static Movie movieDetailsToEntity(
    MovieDetails moviedb, {
    String? certification,
  }) =>
      Movie(
        adult: moviedb.adult,
        backdropPath: _imageUrl(moviedb.backdropPath, size: 'w780'),
        genreIds: moviedb.genres.map((e) => e.name).toList(),
        id: moviedb.id,
        originalLanguage: moviedb.originalLanguage,
        originalTitle: moviedb.originalTitle,
        overview: moviedb.overview,
        popularity: moviedb.popularity,
        posterPath: _imageUrl(moviedb.posterPath),
        releaseDate: moviedb.releaseDate,
        title: moviedb.title,
        video: moviedb.video,
        voteAverage: moviedb.voteAverage,
        voteCount: moviedb.voteCount,
        mediaType: MediaType.movie,
        certification: certification,
      );

  static Movie tvDBToEntity(TvMovieDB tv) => Movie(
        adult: tv.adult,
        backdropPath: _imageUrl(tv.backdropPath, size: 'w780'),
        genreIds: tv.genreIds.map((e) => e.toString()).toList(),
        id: tv.id,
        originalLanguage: tv.originalLanguage,
        originalTitle: tv.originalName,
        overview: tv.overview,
        popularity: tv.popularity,
        posterPath: _imageUrl(tv.posterPath),
        releaseDate: tv.firstAirDate,
        title: tv.name,
        video: false,
        voteAverage: tv.voteAverage,
        voteCount: tv.voteCount,
        mediaType: MediaType.tv,
      );

  static Movie tvDetailsToEntity(
    TvDetails tv, {
    String? certification,
  }) =>
      Movie(
        adult: tv.adult,
        backdropPath: _imageUrl(tv.backdropPath, size: 'w780'),
        genreIds: tv.genres.map((e) => e.name).toList(),
        id: tv.id,
        originalLanguage: tv.originalLanguage,
        originalTitle: tv.originalName,
        overview: tv.overview,
        popularity: tv.popularity,
        posterPath: _imageUrl(tv.posterPath),
        releaseDate: tv.firstAirDate,
        title: tv.name,
        video: false,
        voteAverage: tv.voteAverage,
        voteCount: tv.voteCount,
        mediaType: MediaType.tv,
        certification: certification,
      );
}
