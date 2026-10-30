import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/widgets/shared/media_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DubbingActorsByMovie extends ConsumerWidget {
  final Movie movie;

  const DubbingActorsByMovie({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);
    final language = ref.watch(settingsProvider.select((s) => s.language));

    final isSameLanguage = movie.originalLanguage.toLowerCase() ==
        language.code.toLowerCase();

    if (isSameLanguage) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: _DubbingInfoBanner(
          title: l10n.dubbingCastTitle,
          badge: language.badge,
          message: l10n.sameAsOriginalDubbing,
        ),
      );
    }

    final dubbingFuture = ref.watch(
      dubbingByMovieProvider((
        id: movie.id,
        mediaType: movie.mediaType,
        title: movie.title,
        originalTitle: movie.originalTitle,
        originalLanguage: movie.originalLanguage,
        language: language,
      )),
    );

    return dubbingFuture.when(
      loading: () => Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionHeader(
              title: l10n.dubbingCastTitle,
              badge: language.badge,
            ),
            const SizedBox(height: 16),
            const Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppTheme.crimsonAccent,
              ),
            ),
          ],
        ),
      ),
      error: (_, __) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: _DubbingInfoBanner(
          title: l10n.dubbingCastTitle,
          badge: language.badge,
          message: l10n.noDubbingFound(language.nativeName),
        ),
      ),
      data: (actors) {
        if (actors.isEmpty) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: _DubbingInfoBanner(
              title: l10n.dubbingCastTitle,
              badge: language.badge,
              message: l10n.noDubbingFound(language.nativeName),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: _SectionHeader(
                title: l10n.dubbingCastTitle,
                badge: '${language.badge} · ${actors.first.source}',
              ),
            ),
            SizedBox(
              height: 278,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemCount: actors.length,
                itemBuilder: (context, index) {
                  final actor = actors[index];

                  return Container(
                    padding: const EdgeInsets.all(6),
                    width: 140,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FadeInRight(
                          duration: const Duration(milliseconds: 300),
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: MediaImage(
                                  imageUrl: actor.profilePath,
                                  height: 170,
                                  width: 128,
                                  fallbackIcon: Icons.record_voice_over_rounded,
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.crimsonAccent
                                        .withValues(alpha: 0.9),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(
                                    Icons.mic_rounded,
                                    size: 13,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          actor.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (actor.character.isNotEmpty)
                          Text(
                            actor.character,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppTheme.crimsonAccent,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        if ((actor.originalActor ?? '').isNotEmpty)
                          Text(
                            l10n.voiceOfLabel(actor.originalActor!),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 10.5,
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String badge;

  const _SectionHeader({
    required this.title,
    required this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            color: AppTheme.crimsonAccent,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: AppTheme.crimsonAccent.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.crimsonAccent.withValues(alpha: 0.45),
            ),
          ),
          child: Text(
            badge,
            style: const TextStyle(
              color: AppTheme.crimsonAccent,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _DubbingInfoBanner extends StatelessWidget {
  final String title;
  final String badge;
  final String message;

  const _DubbingInfoBanner({
    required this.title,
    required this.badge,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(title: title, badge: badge),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: AppTheme.slateCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.record_voice_over_rounded,
                color: AppTheme.textSecondary,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
