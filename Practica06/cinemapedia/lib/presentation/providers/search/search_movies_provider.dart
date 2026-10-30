import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:cinemapedia/presentation/providers/settings/settings_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchQueryProvider = StateProvider<String>((ref) {
  ref.watch(settingsProvider);
  return '';
});

final searchedMoviesProvider =
    StateNotifierProvider<SearchedMoviesNotifier, List<Movie>>((ref) {
  final movieRepository = ref.watch(movieRepositoryProvider);
  final mediaType = ref.watch(settingsProvider.select((s) => s.contentType));

  return SearchedMoviesNotifier(
    searchMovies: (String query) =>
        movieRepository.searchMovies(query, mediaType: mediaType),
    ref: ref,
  );
});

typedef SearchMoviesCallback = Future<List<Movie>> Function(String query);

class SearchedMoviesNotifier extends StateNotifier<List<Movie>> {
  final SearchMoviesCallback searchMovies;
  final Ref ref;

  SearchedMoviesNotifier({
    required this.searchMovies,
    required this.ref,
  }) : super([]);

  Future<List<Movie>> searchMoviesByQuery(String query) async {
    ref.read(searchQueryProvider.notifier).state = query;
    if (query.trim().isEmpty) {
      state = [];
      return [];
    }
    final List<Movie> movies = await searchMovies(query);
    if (mounted) {
      state = movies;
    }
    return movies;
  }
}
