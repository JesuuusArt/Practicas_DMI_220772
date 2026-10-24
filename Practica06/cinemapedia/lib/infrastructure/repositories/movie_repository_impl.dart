import 'package:cinemapedia/domain/datasources/movies_datasource.dart';
import 'package:cinemapedia/domain/entities/entities.dart';
import 'package:cinemapedia/domain/repositories/movies_repository.dart';

class MovieRepositoryImpl extends MoviesRepository {
  final MoviesDatasource datasource;
  MovieRepositoryImpl(this.datasource);

  @override
  Future<List<Movie>> getNowPlaying({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  }) {
    return datasource.getNowPlaying(page: page, mediaType: mediaType);
  }

  @override
  Future<List<Movie>> getPopular({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  }) {
    return datasource.getPopular(page: page, mediaType: mediaType);
  }

  @override
  Future<List<Movie>> getTopRated({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  }) {
    return datasource.getTopRated(page: page, mediaType: mediaType);
  }

  @override
  Future<List<Movie>> getUpcoming({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  }) {
    return datasource.getUpcoming(page: page, mediaType: mediaType);
  }

  @override
  Future<Movie> getMovieById(
    String id, {
    MediaType mediaType = MediaType.movie,
  }) {
    return datasource.getMovieById(id, mediaType: mediaType);
  }

  @override
  Future<List<Movie>> searchMovies(
    String query, {
    MediaType mediaType = MediaType.movie,
  }) {
    return datasource.searchMovies(query, mediaType: mediaType);
  }

  @override
  Future<List<Movie>> getSimilarMovies(
    int id, {
    MediaType mediaType = MediaType.movie,
  }) {
    return datasource.getSimilarMovies(id, mediaType: mediaType);
  }

  @override
  Future<List<Video>> getYoutubeVideosById(
    int id, {
    MediaType mediaType = MediaType.movie,
  }) {
    return datasource.getYoutubeVideosById(id, mediaType: mediaType);
  }
}
