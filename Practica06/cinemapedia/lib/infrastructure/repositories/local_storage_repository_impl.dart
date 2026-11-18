import 'package:cinemapedia/domain/datasources/local_storage_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/repositories/local_storage_repository.dart';

class LocalStorageRepositoryImpl extends LocalStorageRepository {
  final LocalStorageDatasource datasource;

  LocalStorageRepositoryImpl(this.datasource);

  @override
  Future<bool> isMovieFavorite(
    int movieId, {
    MediaType mediaType = MediaType.movie,
  }) {
    return datasource.isMovieFavorite(movieId, mediaType: mediaType);
  }

  @override
  Future<List<Movie>> loadMovies({
    int limit = 10,
    int offset = 0,
    MediaType mediaType = MediaType.movie,
  }) {
    return datasource.loadMovies(
      limit: limit,
      offset: offset,
      mediaType: mediaType,
    );
  }

  @override
  Future<void> toggleFavorite(Movie movie) {
    return datasource.toggleFavorite(movie);
  }
}
