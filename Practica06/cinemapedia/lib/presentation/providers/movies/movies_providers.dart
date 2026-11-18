import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:cinemapedia/presentation/providers/settings/settings_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final nowPlayingMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
  final repo = ref.watch(movieRepositoryProvider);
  final mediaType = ref.watch(settingsProvider.select((s) => s.contentType));
  return MoviesNotifier(
    fetchMoreMovies: ({int page = 1}) =>
        repo.getNowPlaying(page: page, mediaType: mediaType),
  )..loadNextPage();
});

final popularMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
  final repo = ref.watch(movieRepositoryProvider);
  final mediaType = ref.watch(settingsProvider.select((s) => s.contentType));
  return MoviesNotifier(
    fetchMoreMovies: ({int page = 1}) =>
        repo.getPopular(page: page, mediaType: mediaType),
  )..loadNextPage();
});

final upcomingMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
  final repo = ref.watch(movieRepositoryProvider);
  final mediaType = ref.watch(settingsProvider.select((s) => s.contentType));
  return MoviesNotifier(
    fetchMoreMovies: ({int page = 1}) =>
        repo.getUpcoming(page: page, mediaType: mediaType),
  )..loadNextPage();
});

final topRatedMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
  final repo = ref.watch(movieRepositoryProvider);
  final mediaType = ref.watch(settingsProvider.select((s) => s.contentType));
  return MoviesNotifier(
    fetchMoreMovies: ({int page = 1}) =>
        repo.getTopRated(page: page, mediaType: mediaType),
  )..loadNextPage();
});

typedef MovieCallback = Future<List<Movie>> Function({int page});

class MoviesNotifier extends StateNotifier<List<Movie>> {
  int currentPage = 0;
  bool isLoading = false;
  bool hasReachedEnd = false;
  final MovieCallback fetchMoreMovies;

  MoviesNotifier({
    required this.fetchMoreMovies,
  }) : super([]);

  Future<void> loadNextPage() async {
    if (isLoading || hasReachedEnd) return;
    isLoading = true;

    try {
      currentPage++;
      final List<Movie> movies = await fetchMoreMovies(page: currentPage);
      if (movies.isEmpty) {
        hasReachedEnd = true;
      } else {
        final existingIds = state.map((m) => m.id).toSet();
        final unique = movies.where((m) => !existingIds.contains(m.id)).toList();
        if (mounted) {
          state = [...state, ...unique];
        }
      }
    } catch (_) {
      currentPage = currentPage > 0 ? currentPage - 1 : 0;
    } finally {
      await Future.delayed(const Duration(milliseconds: 250));
      isLoading = false;
    }
  }
}
