import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/actors/actors_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final actorsByMovieProvider =
    StateNotifierProvider<ActorsByMovieNotifier, Map<String, List<Actor>>>((ref) {
  final actorsRepository = ref.watch(actorsRepositoryProvider);
  return ActorsByMovieNotifier(
    getActors: (String id, MediaType mediaType) =>
        actorsRepository.getActorsByMovie(id, mediaType: mediaType),
  );
});

typedef GetActorsCallback = Future<List<Actor>> Function(
  String id,
  MediaType mediaType,
);

class ActorsByMovieNotifier extends StateNotifier<Map<String, List<Actor>>> {
  final GetActorsCallback getActors;

  ActorsByMovieNotifier({
    required this.getActors,
  }) : super({});

  Future<void> loadActors(
    String id, {
    MediaType mediaType = MediaType.movie,
  }) async {
    final key = '${mediaType.name}:$id';
    if (state[key] != null) return;
    final List<Actor> actors = await getActors(id, mediaType);
    if (mounted) {
      state = {...state, key: actors};
    }
  }
}
