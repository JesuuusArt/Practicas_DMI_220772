import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final movieInfoProvider =
    StateNotifierProvider<MovieMapNotifier, Map<String, Movie>>((ref) {
  final movieRepository = ref.watch(movieRepositoryProvider);
  return MovieMapNotifier(
    getMovie: (String id, MediaType mediaType) =>
        movieRepository.getMovieById(id, mediaType: mediaType),
  );
});

typedef GetMovieCallback = Future<Movie> Function(String id, MediaType mediaType);

class MovieMapNotifier extends StateNotifier<Map<String, Movie>> {
  final GetMovieCallback getMovie;

  MovieMapNotifier({
    required this.getMovie,
  }) : super({});

  Future<void> loadMovie(String id, {MediaType mediaType = MediaType.movie}) async {
    final key = '${mediaType.name}:$id';
    if (state[key] != null) return;
    final movie = await getMovie(id, mediaType);
    if (mounted) {
      state = {...state, key: movie};
    }
  }
}
