import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class FavoritesView extends ConsumerStatefulWidget {
  const FavoritesView({super.key});

  @override
  FavoritesViewState createState() => FavoritesViewState();
}

class FavoritesViewState extends ConsumerState<FavoritesView>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);

    final l10n = ref.watch(l10nProvider);
    final isSeries = ref.watch(settingsProvider.select((s) => s.isSeries));
    final favoriteMovies = ref.watch(favoriteMoviesProvider).values.toList();

    return Column(
      children: [
        const CustomAppbar(),
        if (favoriteMovies.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Row(
              children: [
                Text(
                  l10n.navFavorites,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.crimsonAccent.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppTheme.crimsonAccent.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Text(
                    '${favoriteMovies.length}',
                    style: const TextStyle(
                      color: AppTheme.crimsonAccent,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: favoriteMovies.isEmpty
              ? FadeIn(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 84,
                            height: 84,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  AppTheme.crimsonAccent.withValues(alpha: 0.14),
                              border: Border.all(
                                color: AppTheme.crimsonAccent
                                    .withValues(alpha: 0.4),
                              ),
                            ),
                            child: const Icon(
                              Icons.favorite_outline_rounded,
                              size: 42,
                              color: AppTheme.crimsonAccent,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            l10n.noFavoritesTitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.noFavoritesSubtitle(isSeries: isSeries),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 15,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 24),
                          FilledButton.icon(
                            onPressed: () => context.go('/home/0'),
                            icon: const Icon(Icons.search_rounded),
                            label: Text(l10n.startSearching),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : MovieMasonry(
                  loadNextPage: () => ref
                      .read(favoriteMoviesProvider.notifier)
                      .loadNextPage(),
                  movies: favoriteMovies,
                ),
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
