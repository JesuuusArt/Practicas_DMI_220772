import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  HomeViewState createState() => HomeViewState();
}

class HomeViewState extends ConsumerState<HomeView>
    with AutomaticKeepAliveClientMixin {
  final _scrollController = ScrollController();
  bool _showScrollTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final shouldShow = _scrollController.offset > 360;
      if (shouldShow != _showScrollTop && mounted) {
        setState(() => _showScrollTop = shouldShow);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    ref.invalidate(nowPlayingMoviesProvider);
    ref.invalidate(upcomingMoviesProvider);
    ref.invalidate(topRatedMoviesProvider);
    ref.invalidate(popularMoviesProvider);
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final initialLoading = ref.watch(initialLoadingProvider);
    if (initialLoading) return const FullScreenLoader();

    final l10n = ref.watch(l10nProvider);
    final isSeries = ref.watch(settingsProvider.select((s) => s.isSeries));

    final slideShowMovies = ref.watch(moviesSlideshowProvider);
    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);
    final topRatedMovies = ref.watch(topRatedMoviesProvider);
    final upcomingMovies = ref.watch(upcomingMoviesProvider);

    return Stack(
      children: [
        FadeIn(
          duration: const Duration(milliseconds: 350),
          child: RefreshIndicator(
            color: AppTheme.crimsonAccent,
            backgroundColor: AppTheme.slateCard,
            onRefresh: _onRefresh,
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                const SliverAppBar(
                  floating: true,
                  snap: true,
                  automaticallyImplyLeading: false,
                  flexibleSpace: FlexibleSpaceBar(
                    titlePadding: EdgeInsets.zero,
                    title: CustomAppbar(),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return Column(
                        children: [
                          const SizedBox(height: 6),
                          MoviesSlideshow(movies: slideShowMovies),
                          const SizedBox(height: 6),
                          MovieHorizontalListview(
                            movies: nowPlayingMovies,
                            title: isSeries
                                ? l10n.onTheAirTitle
                                : l10n.nowPlayingTitle,
                            subTitle: isSeries
                                ? l10n.onTheAirSubtitle
                                : l10n.nowPlayingSubtitle,
                            loadNextPage: () => ref
                                .read(nowPlayingMoviesProvider.notifier)
                                .loadNextPage(),
                          ),
                          MovieHorizontalListview(
                            movies: upcomingMovies,
                            title: isSeries
                                ? l10n.airingTodayTitle
                                : l10n.upcomingTitle,
                            subTitle: isSeries
                                ? l10n.airingTodaySubtitle
                                : l10n.upcomingSubtitle,
                            loadNextPage: () => ref
                                .read(upcomingMoviesProvider.notifier)
                                .loadNextPage(),
                          ),
                          MovieHorizontalListview(
                            movies: topRatedMovies,
                            title: l10n.topRatedTitle,
                            subTitle: l10n.topRatedSubtitle,
                            loadNextPage: () => ref
                                .read(topRatedMoviesProvider.notifier)
                                .loadNextPage(),
                          ),
                          const SizedBox(height: 16),
                        ],
                      );
                    },
                    childCount: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_showScrollTop)
          Positioned(
            right: 16,
            bottom: 16,
            child: FadeInUp(
              duration: const Duration(milliseconds: 220),
              child: FloatingActionButton.small(
                backgroundColor: AppTheme.crimsonAccent,
                foregroundColor: Colors.white,
                onPressed: () => _scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 450),
                  curve: Curves.easeOutCubic,
                ),
                child: const Icon(Icons.arrow_upward_rounded),
              ),
            ),
          ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
