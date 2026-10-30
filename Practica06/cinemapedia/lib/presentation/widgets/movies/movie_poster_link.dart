import 'dart:math';

import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/widgets/shared/media_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MoviePosterLink extends StatelessWidget {
  final Movie movie;

  const MoviePosterLink({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    final random = Random(movie.id);

    return FadeInUp(
      from: random.nextInt(50) + 30,
      delay: Duration(milliseconds: random.nextInt(250)),
      duration: const Duration(milliseconds: 350),
      child: GestureDetector(
        onTap: () => context.push(
          '/home/0/movie/${movie.id}?type=${movie.mediaType.name}',
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: MediaImage(
            imageUrl: movie.posterPath,
            height: 185,
          ),
        ),
      ),
    );
  }
}
