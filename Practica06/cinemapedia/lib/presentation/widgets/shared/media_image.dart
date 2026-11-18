import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:flutter/material.dart';

class MediaImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final IconData fallbackIcon;

  const MediaImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.movie_creation_outlined,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) {
      return _FallbackBox(
        width: width,
        height: height,
        icon: fallbackIcon,
      );
    }

    return FadeInImage(
      width: width,
      height: height,
      fit: fit,
      placeholder: const AssetImage('assets/loaders/bottle-loader.gif'),
      image: NetworkImage(imageUrl),
      imageErrorBuilder: (_, __, ___) => _FallbackBox(
        width: width,
        height: height,
        icon: fallbackIcon,
      ),
    );
  }
}

class _FallbackBox extends StatelessWidget {
  final double? width;
  final double? height;
  final IconData icon;

  const _FallbackBox({
    this.width,
    this.height,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: AppTheme.slateCard,
      alignment: Alignment.center,
      child: Icon(
        icon,
        color: AppTheme.textSecondary,
        size: 32,
      ),
    );
  }
}
