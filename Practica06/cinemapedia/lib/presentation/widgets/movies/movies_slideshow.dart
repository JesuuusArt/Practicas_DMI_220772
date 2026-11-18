import 'dart:async';

import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/widgets/shared/media_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MoviesSlideshow extends ConsumerStatefulWidget {
  final List<Movie> movies;

  const MoviesSlideshow({
    super.key,
    required this.movies,
  });

  @override
  ConsumerState<MoviesSlideshow> createState() => _MoviesSlideshowState();
}

class _MoviesSlideshowState extends ConsumerState<MoviesSlideshow> {
  late final PageController _pageController;
  Timer? _autoplayTimer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.88);
    _startAutoplay();
  }

  @override
  void didUpdateWidget(covariant MoviesSlideshow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.movies.length != widget.movies.length ||
        (widget.movies.isNotEmpty &&
            oldWidget.movies.isNotEmpty &&
            oldWidget.movies.first.id != widget.movies.first.id)) {
      _currentIndex = 0;
      if (_pageController.hasClients) {
        _pageController.jumpToPage(0);
      }
      _startAutoplay();
    }
  }

  void _startAutoplay() {
    _autoplayTimer?.cancel();
    if (widget.movies.length <= 1) return;
    _autoplayTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_pageController.hasClients || widget.movies.isEmpty) {
        return;
      }
      final next = (_currentIndex + 1) % widget.movies.length;
      _animateTo(next);
    });
  }

  void _animateTo(int target) {
    if (!mounted || !_pageController.hasClients || widget.movies.isEmpty) return;
    final wrapped = (target + widget.movies.length) % widget.movies.length;
    _pageController.animateToPage(
      wrapped,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  void _manualGoTo(int target) {
    _animateTo(target);
    _startAutoplay();
  }

  @override
  void dispose() {
    _autoplayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.movies.isEmpty) return const SizedBox.shrink();
    final l10n = ref.watch(l10nProvider);

    return Column(
      children: [
        SizedBox(
          height: 230,
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: widget.movies.length,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                itemBuilder: (context, index) {
                  final movie = widget.movies[index];
                  return AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, child) {
                      double scale = 1.0;
                      if (_pageController.position.haveDimensions) {
                        final page =
                            _pageController.page ?? _currentIndex.toDouble();
                        scale = (1 - ((page - index).abs() * 0.08))
                            .clamp(0.90, 1.0);
                      } else {
                        scale = index == _currentIndex ? 1.0 : 0.92;
                      }
                      return Transform.scale(
                        scale: scale,
                        child: child,
                      );
                    },
                    child: _Slide(
                      movie: movie,
                      fallbackOverview: l10n.noOverview,
                    ),
                  );
                },
              ),
              if (widget.movies.length > 1) ...[
                Positioned(
                  left: 10,
                  child: _ArrowButton(
                    icon: Icons.chevron_left_rounded,
                    onTap: () => _manualGoTo(_currentIndex - 1),
                  ),
                ),
                Positioned(
                  right: 10,
                  child: _ArrowButton(
                    icon: Icons.chevron_right_rounded,
                    onTap: () => _manualGoTo(_currentIndex + 1),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.movies.length, (index) {
            final isActive = index == _currentIndex;
            return GestureDetector(
              onTap: () => _manualGoTo(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: isActive ? 22 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isActive
                      ? AppTheme.crimsonAccent
                      : AppTheme.textSecondary.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ArrowButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.55),
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final Movie movie;
  final String fallbackOverview;

  const _Slide({
    required this.movie,
    required this.fallbackOverview,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl =
        movie.backdropPath.isNotEmpty ? movie.backdropPath : movie.posterPath;
    final description = movie.overview.trim().isNotEmpty
        ? movie.overview.trim()
        : fallbackOverview;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.45),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: GestureDetector(
            onTap: () => context.push(
              '/home/0/movie/${movie.id}?type=${movie.mediaType.name}',
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                MediaImage(imageUrl: imageUrl),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.15, 0.55, 1.0],
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.45),
                        Colors.black.withValues(alpha: 0.92),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        movie.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          shadows: [
                            Shadow(color: Colors.black87, blurRadius: 6),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.88),
                          fontSize: 12,
                          height: 1.3,
                          shadows: const [
                            Shadow(color: Colors.black87, blurRadius: 4),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
