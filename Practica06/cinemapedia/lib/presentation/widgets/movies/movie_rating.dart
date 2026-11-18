import 'package:cinemapedia/config/helpers/human_formats.dart';
import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:flutter/material.dart';

class MovieRating extends StatelessWidget {
  final double voteAverage;

  const MovieRating({
    super.key,
    required this.voteAverage,
  });

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.star_rounded,
          color: AppTheme.starGold,
          size: 18,
        ),
        const SizedBox(width: 4),
        Text(
          HumanFormats.number(voteAverage, 1),
          style: textStyles.bodyMedium?.copyWith(
            color: AppTheme.starGold,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
