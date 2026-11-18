import 'package:cinemapedia/config/constants/app_language.dart';
import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/datasources/actors_datasource.dart';
import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/infrastructure/mappers/actor_mapper.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/credits_response.dart';
import 'package:dio/dio.dart';

class ActorMovieDbDatasource extends ActorsDatasource {
  final AppLanguage language;
  late final Dio dio;

  ActorMovieDbDatasource({this.language = AppLanguage.es}) {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.themoviedb.org/3',
        queryParameters: {
          'api_key': Environment.theMovieDbKey,
          'language': language.tmdbCode,
        },
      ),
    );
  }

  @override
  Future<List<Actor>> getActorsByMovie(
    String movieId, {
    MediaType mediaType = MediaType.movie,
  }) async {
    final path = mediaType == MediaType.tv
        ? '/tv/$movieId/credits'
        : '/movie/$movieId/credits';

    final response = await dio.get(path);
    final castResponse = CreditsResponse.fromJson(response.data);

    return castResponse.cast.map(ActorMapper.castToEntity).toList();
  }
}
