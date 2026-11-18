import 'package:cinemapedia/domain/entities/movie.dart';

abstract class LocalStorageRepository {
  Future<void> toggleFavorite(Movie movie);

  Future<bool> isMovieFavorite(
    int movieId, {
    MediaType mediaType = MediaType.movie,
  });

  Future<List<Movie>> loadMovies({
    int limit = 10,
    int offset = 0,
    MediaType mediaType = MediaType.movie,
  });
}
