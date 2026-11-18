import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:cinemapedia/domain/entities/entities.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final similarMoviesProvider =
    FutureProvider.family<List<Movie>, ({int id, MediaType mediaType})>(
        (ref, args) {
  final movieRepository = ref.watch(movieRepositoryProvider);
  return movieRepository.getSimilarMovies(
    args.id,
    mediaType: args.mediaType,
  );
});

class SimilarMovies extends ConsumerWidget {
  final int movieId;
  final MediaType mediaType;

  const SimilarMovies({
    super.key,
    required this.movieId,
    required this.mediaType,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);
    final similarMoviesFuture = ref.watch(
      similarMoviesProvider((id: movieId, mediaType: mediaType)),
    );

    return similarMoviesFuture.when(
      data: (movies) => _Recommendations(
        movies: movies,
        title: mediaType == MediaType.tv
            ? l10n.similarSeriesTitle
            : l10n.similarMoviesTitle,
      ),
      error: (_, __) => Padding(
        padding: const EdgeInsets.all(16),
        child: Center(child: Text(l10n.couldNotLoadSimilar)),
      ),
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppTheme.crimsonAccent,
          ),
        ),
      ),
    );
  }
}

class _Recommendations extends StatelessWidget {
  final List<Movie> movies;
  final String title;

  const _Recommendations({
    required this.movies,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 32, top: 8),
      child: MovieHorizontalListview(
        title: title,
        movies: movies,
      ),
    );
  }
}
