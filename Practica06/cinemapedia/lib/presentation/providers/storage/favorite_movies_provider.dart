import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/repositories/local_storage_repository.dart';
import 'package:cinemapedia/presentation/providers/settings/settings_provider.dart';
import 'package:cinemapedia/presentation/providers/storage/local_storage_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final favoriteMoviesProvider =
    StateNotifierProvider<StorageMoviesNotifier, Map<int, Movie>>((ref) {
  final localStorageRepository = ref.watch(localStorageRepositoryProvider);
  final mediaType = ref.watch(settingsProvider.select((s) => s.contentType));
  return StorageMoviesNotifier(
    localStorageRepository: localStorageRepository,
    mediaType: mediaType,
  )..loadNextPage();
});

class StorageMoviesNotifier extends StateNotifier<Map<int, Movie>> {
  int page = 0;
  final LocalStorageRepository localStorageRepository;
  final MediaType mediaType;

  StorageMoviesNotifier({
    required this.localStorageRepository,
    required this.mediaType,
  }) : super({});

  Future<List<Movie>> loadNextPage() async {
    final movies = await localStorageRepository.loadMovies(
      offset: page * 20,
      limit: 20,
      mediaType: mediaType,
    );
    page++;

    final tempMoviesMap = <int, Movie>{};
    for (final movie in movies) {
      tempMoviesMap[movie.id] = movie;
    }

    if (mounted) {
      state = {...state, ...tempMoviesMap};
    }

    return movies;
  }

  Future<void> toggleFavorite(Movie movie) async {
    await localStorageRepository.toggleFavorite(movie);
    if (movie.mediaType != mediaType) return;

    final bool isMovieInFavorites = state[movie.id] != null;
    if (isMovieInFavorites) {
      final next = Map<int, Movie>.from(state);
      next.remove(movie.id);
      state = next;
    } else {
      state = {movie.id: movie, ...state};
    }
  }
}
