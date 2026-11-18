import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/domain/entities/movie.dart';

abstract class ActorsDatasource {
  Future<List<Actor>> getActorsByMovie(
    String movieId, {
    MediaType mediaType = MediaType.movie,
  });
}
