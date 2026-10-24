import 'package:cinemapedia/domain/entities/entities.dart';

abstract class MoviesRepository {
  Future<List<Movie>> getNowPlaying({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  });

  Future<List<Movie>> getPopular({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  });

  Future<List<Movie>> getUpcoming({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  });

  Future<List<Movie>> getTopRated({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  });

  Future<Movie> getMovieById(
    String id, {
    MediaType mediaType = MediaType.movie,
  });

  Future<List<Movie>> searchMovies(
    String query, {
    MediaType mediaType = MediaType.movie,
  });

  Future<List<Movie>> getSimilarMovies(
    int id, {
    MediaType mediaType = MediaType.movie,
  });

  Future<List<Video>> getYoutubeVideosById(
    int id, {
    MediaType mediaType = MediaType.movie,
  });
}
