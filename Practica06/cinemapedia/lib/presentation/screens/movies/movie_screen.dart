import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/config/helpers/human_formats.dart';
import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovieScreen extends ConsumerStatefulWidget {
  static const name = 'movie-screen';

  final String movieId;
  final MediaType mediaType;

  const MovieScreen({
    super.key,
    required this.movieId,
    this.mediaType = MediaType.movie,
  });

  @override
  MovieScreenState createState() => MovieScreenState();
}

class MovieScreenState extends ConsumerState<MovieScreen> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    ref
        .read(movieInfoProvider.notifier)
        .loadMovie(widget.movieId, mediaType: widget.mediaType);
    ref
        .read(actorsByMovieProvider.notifier)
        .loadActors(widget.movieId, mediaType: widget.mediaType);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(settingsProvider.select((s) => s.language), (_, __) {
      _loadData();
    });

    final key = '${widget.mediaType.name}:${widget.movieId}';
    final Movie? movie = ref.watch(movieInfoProvider)[key];

    if (movie == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: AppTheme.crimsonAccent,
          ),
        ),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
          _CustomSliverAppBar(movie: movie),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _MovieDetails(movie: movie),
              childCount: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _MovieDetails extends ConsumerWidget {
  final Movie movie;

  const _MovieDetails({required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    final textStyles = Theme.of(context).textTheme;
    final l10n = ref.watch(l10nProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TitleAndOverview(
          movie: movie,
          size: size,
          textStyles: textStyles,
        ),
        _Genres(movie: movie),
        ActorsByMovie(
          movieId: movie.id.toString(),
          mediaType: movie.mediaType,
          originalLanguage: movie.originalLanguage,
        ),
        DubbingActorsByMovie(movie: movie),
        VideosFromMovie(
          movieId: movie.id,
          mediaType: movie.mediaType,
        ),
        SimilarMovies(
          movieId: movie.id,
          mediaType: movie.mediaType,
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 28),
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.slateCard,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.starGold.withValues(alpha: 0.3),
                ),
              ),
              child: Text(
                '${l10n.appName} · ${l10n.studentIdLabel}',
                style: const TextStyle(
                  color: AppTheme.starGold,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Genres extends StatelessWidget {
  const _Genres({required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    if (movie.genreIds.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 6,
        children: movie.genreIds
            .map(
              (genre) => Chip(
                label: Text(genre),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _TitleAndOverview extends ConsumerWidget {
  const _TitleAndOverview({
    required this.movie,
    required this.size,
    required this.textStyles,
  });

  final Movie movie;
  final Size size;
  final TextTheme textStyles;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);
    final language = ref.watch(settingsProvider.select((s) => s.language));
    final isSeries = movie.mediaType == MediaType.tv;
    final overviewText = movie.overview.trim().isNotEmpty
        ? movie.overview.trim()
        : l10n.noOverview;
    final certification = (movie.certification ?? '').trim().isNotEmpty
        ? movie.certification!.trim()
        : 'NR';

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: MediaImage(
              imageUrl: movie.posterPath,
              width: size.width * 0.30,
              height: size.width * 0.45,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  style: textStyles.titleLarge?.copyWith(fontSize: 20),
                ),
                const SizedBox(height: 8),
                Text(
                  overviewText,
                  style: textStyles.bodyMedium,
                ),
                const SizedBox(height: 12),
                MovieRating(voteAverage: movie.voteAverage),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      isSeries ? l10n.firstAirLabel : l10n.releaseLabel,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      HumanFormats.shortDate(
                        movie.releaseDate,
                        locale: language.intlLocale,
                      ),
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      l10n.ratingAgeLabel,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: certification == 'NR'
                            ? AppTheme.slateCard
                            : AppTheme.crimsonAccent.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: certification == 'NR'
                              ? Colors.white.withValues(alpha: 0.18)
                              : AppTheme.crimsonAccent,
                        ),
                      ),
                      child: Text(
                        '$certification · ${language.countryCode}',
                        style: TextStyle(
                          color: certification == 'NR'
                              ? AppTheme.textSecondary
                              : AppTheme.textPrimary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final isFavoriteProvider = FutureProvider.family
    .autoDispose<bool, ({int id, MediaType mediaType})>((ref, args) {
  final localStorageRepository = ref.watch(localStorageRepositoryProvider);
  return localStorageRepository.isMovieFavorite(
    args.id,
    mediaType: args.mediaType,
  );
});

class _CustomSliverAppBar extends ConsumerWidget {
  final Movie movie;

  const _CustomSliverAppBar({required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavoriteFuture = ref.watch(
      isFavoriteProvider((id: movie.id, mediaType: movie.mediaType)),
    );
    final size = MediaQuery.of(context).size;
    final scaffoldBackgroundColor = Theme.of(context).scaffoldBackgroundColor;

    return SliverAppBar(
      backgroundColor: AppTheme.obsidianBg,
      expandedHeight: size.height * 0.62,
      foregroundColor: Colors.white,
      actions: [
        IconButton(
          onPressed: () async {
            await ref
                .read(favoriteMoviesProvider.notifier)
                .toggleFavorite(movie);
            ref.invalidate(
              isFavoriteProvider((id: movie.id, mediaType: movie.mediaType)),
            );
          },
          icon: isFavoriteFuture.when(
            loading: () => const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            ),
            data: (isFavorite) => AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              transitionBuilder: (child, anim) =>
                  ScaleTransition(scale: anim, child: child),
              child: isFavorite
                  ? const Icon(
                      Icons.favorite_rounded,
                      key: ValueKey('fav-on'),
                      color: AppTheme.crimsonAccent,
                      size: 28,
                    )
                  : const Icon(
                      Icons.favorite_border_rounded,
                      key: ValueKey('fav-off'),
                      size: 28,
                    ),
            ),
            error: (_, __) => const Icon(Icons.favorite_border_rounded),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: EdgeInsets.zero,
        title: _CustomGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.68, 1.0],
          colors: [
            Colors.transparent,
            scaffoldBackgroundColor,
          ],
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            FadeIn(
              duration: const Duration(milliseconds: 350),
              child: MediaImage(
                imageUrl: movie.posterPath.isNotEmpty
                    ? movie.posterPath
                    : movie.backdropPath,
              ),
            ),
            const _CustomGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              stops: [0.0, 0.25],
              colors: [
                Colors.black54,
                Colors.transparent,
              ],
            ),
            const _CustomGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: [0.0, 0.3],
              colors: [
                Colors.black87,
                Colors.transparent,
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomGradient extends StatelessWidget {
  final AlignmentGeometry begin;
  final AlignmentGeometry end;
  final List<double> stops;
  final List<Color> colors;

  const _CustomGradient({
    this.begin = Alignment.centerLeft,
    this.end = Alignment.centerRight,
    required this.stops,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: begin,
            end: end,
            stops: stops,
            colors: colors,
          ),
        ),
      ),
    );
  }
}
