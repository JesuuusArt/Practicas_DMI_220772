import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/delegates/search_movie_delegate.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CustomAppbar extends ConsumerWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);
    final settings = ref.watch(settingsProvider);

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Scaffold.maybeOf(context)?.openDrawer(),
              icon: const Icon(Icons.menu_rounded),
              tooltip: l10n.settingsTitle,
            ),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: AppTheme.crimsonAccent,
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(
                Icons.movie_filter_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                l10n.appName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.2,
                    ),
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(
                color: AppTheme.slateCard,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.starGold.withValues(alpha: 0.45),
                ),
              ),
              child: Text(
                l10n.studentId,
                style: const TextStyle(
                  color: AppTheme.starGold,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppTheme.crimsonAccent.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.crimsonAccent.withValues(alpha: 0.4),
                ),
              ),
              child: Text(
                settings.isSeries ? l10n.seriesOption : l10n.moviesOption,
                style: const TextStyle(
                  color: AppTheme.crimsonAccent,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const Spacer(),
            IconButton(
              onPressed: () {
                final searchedMovies = ref.read(searchedMoviesProvider);
                final searchQuery = ref.read(searchQueryProvider);

                showSearch<Movie?>(
                  query: searchQuery,
                  context: context,
                  delegate: SearchMovieDelegate(
                    initialMovies: searchedMovies,
                    searchMovies: ref
                        .read(searchedMoviesProvider.notifier)
                        .searchMoviesByQuery,
                    searchHint: l10n.searchHint(isSeries: settings.isSeries),
                    emptyPromptText: l10n.searchEmptyPrompt,
                    noResultsText: l10n.searchNoResults,
                  ),
                ).then((movie) {
                  if (movie == null || !context.mounted) return;
                  context.push(
                    '/home/0/movie/${movie.id}?type=${movie.mediaType.name}',
                  );
                });
              },
              icon: const Icon(Icons.search_rounded),
              tooltip: l10n.searchHint(isSeries: settings.isSeries),
            ),
          ],
        ),
      ),
    );
  }
}
