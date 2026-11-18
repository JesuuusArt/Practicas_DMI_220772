import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/credits_response.dart';

class ActorMapper {
  static Actor castToEntity(Cast cast) => Actor(
        id: cast.id,
        name: cast.name,
        profilePath: (cast.profilePath != null && cast.profilePath!.isNotEmpty)
            ? 'https://image.tmdb.org/t/p/w500${cast.profilePath}'
            : '',
        character: cast.character,
      );
}
