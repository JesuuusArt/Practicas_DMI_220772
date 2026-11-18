import 'package:cinemapedia/config/constants/app_language.dart';
import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/datasources/movies_datasource.dart';
import 'package:cinemapedia/domain/entities/entities.dart';
import 'package:cinemapedia/infrastructure/mappers/mappers.dart';
import 'package:cinemapedia/infrastructure/models/models.dart';
import 'package:dio/dio.dart';

class MoviedbDatasource extends MoviesDatasource {
  final AppLanguage language;
  late final Dio dio;

  MoviedbDatasource({this.language = AppLanguage.es}) {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.themoviedb.org/3',
        queryParameters: {
          'api_key': Environment.theMovieDbKey,
          'language': language.tmdbCode,
        },
      ),
    );
  }

  List<Movie> _parseMovieList(Map<String, dynamic> json) {
    final movieDBResponse = MovieDbResponse.fromJson(json);
    return movieDBResponse.results
        .where((m) => m.posterPath.isNotEmpty)
        .map(MovieMapper.movieDBToEntity)
        .toList();
  }

  List<Movie> _parseTvList(Map<String, dynamic> json) {
    final tvResponse = TvDbResponse.fromJson(json);
    return tvResponse.results
        .where((tv) => tv.posterPath.isNotEmpty)
        .map(MovieMapper.tvDBToEntity)
        .toList();
  }

  Future<List<Movie>> _fetchListWithFallback({
    required String path,
    required MediaType mediaType,
    Map<String, dynamic>? queryParameters,
    bool requirePoster = true,
  }) async {
    final response = await dio.get(path, queryParameters: queryParameters);
    final rawData = response.data as Map<String, dynamic>;
    var items = mediaType == MediaType.tv
        ? TvDbResponse.fromJson(rawData)
            .results
            .where((tv) => !requirePoster || tv.posterPath.isNotEmpty)
            .map(MovieMapper.tvDBToEntity)
            .toList()
        : MovieDbResponse.fromJson(rawData)
            .results
            .where((m) => !requirePoster || m.posterPath.isNotEmpty)
            .map(MovieMapper.movieDBToEntity)
            .toList();

    final hasMissingOverview = items.any((item) => item.overview.trim().isEmpty);
    if (hasMissingOverview && language != AppLanguage.en) {
      try {
        final fallbackResponse = await dio.get(
          path,
          queryParameters: {
            ...?queryParameters,
            'language': AppLanguage.en.tmdbCode,
          },
        );
        final fallbackData = fallbackResponse.data as Map<String, dynamic>;
        final fallbackItems = mediaType == MediaType.tv
            ? _parseTvList(fallbackData)
            : _parseMovieList(fallbackData);

        final englishOverviews = <int, String>{
          for (final item in fallbackItems)
            if (item.overview.trim().isNotEmpty) item.id: item.overview,
        };

        items = items.map((item) {
          if (item.overview.trim().isEmpty && englishOverviews.containsKey(item.id)) {
            return item.copyWith(overview: englishOverviews[item.id]);
          }
          return item;
        }).toList();
      } catch (_) {
        // Keep primary response if English fallback request fails
      }
    }

    return items;
  }

  String _formatCertification(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return 'NR';
    if (language == AppLanguage.de && RegExp(r'^\d+$').hasMatch(trimmed)) {
      return 'FSK $trimmed';
    }
    return trimmed;
  }

  String _extractMovieCertification(Map<String, dynamic> data) {
    final releaseDates = data['release_dates'] as Map<String, dynamic>?;
    final results = releaseDates?['results'] as List<dynamic>? ?? const [];

    for (final entry in results) {
      if (entry is! Map<String, dynamic>) continue;
      if (entry['iso_3166_1'] != language.countryCode) continue;

      final releases = entry['release_dates'] as List<dynamic>? ?? const [];
      String? fallbackCert;
      for (final r in releases) {
        if (r is! Map<String, dynamic>) continue;
        final cert = (r['certification'] ?? '').toString().trim();
        if (cert.isEmpty) continue;
        if (r['type'] == 3) {
          return _formatCertification(cert);
        }
        fallbackCert ??= cert;
      }
      if (fallbackCert != null) {
        return _formatCertification(fallbackCert);
      }
    }
    return 'NR';
  }

  String _extractTvCertification(Map<String, dynamic> data) {
    final contentRatings = data['content_ratings'] as Map<String, dynamic>?;
    final results = contentRatings?['results'] as List<dynamic>? ?? const [];

    for (final entry in results) {
      if (entry is! Map<String, dynamic>) continue;
      if (entry['iso_3166_1'] != language.countryCode) continue;
      final rating = (entry['rating'] ?? '').toString().trim();
      if (rating.isNotEmpty) {
        return _formatCertification(rating);
      }
    }
    return 'NR';
  }

  @override
  Future<List<Movie>> getNowPlaying({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  }) {
    final path = mediaType == MediaType.tv ? '/tv/on_the_air' : '/movie/now_playing';
    return _fetchListWithFallback(
      path: path,
      mediaType: mediaType,
      queryParameters: {'page': page},
    );
  }

  @override
  Future<List<Movie>> getPopular({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  }) {
    final path = mediaType == MediaType.tv ? '/tv/popular' : '/movie/popular';
    return _fetchListWithFallback(
      path: path,
      mediaType: mediaType,
      queryParameters: {'page': page},
    );
  }

  @override
  Future<List<Movie>> getTopRated({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  }) {
    final path = mediaType == MediaType.tv ? '/tv/top_rated' : '/movie/top_rated';
    return _fetchListWithFallback(
      path: path,
      mediaType: mediaType,
      queryParameters: {'page': page},
    );
  }

  @override
  Future<List<Movie>> getUpcoming({
    int page = 1,
    MediaType mediaType = MediaType.movie,
  }) {
    final path = mediaType == MediaType.tv ? '/tv/airing_today' : '/movie/upcoming';
    return _fetchListWithFallback(
      path: path,
      mediaType: mediaType,
      queryParameters: {'page': page},
    );
  }

  @override
  Future<Movie> getMovieById(
    String id, {
    MediaType mediaType = MediaType.movie,
  }) async {
    final isTv = mediaType == MediaType.tv;
    final path = isTv ? '/tv/$id' : '/movie/$id';
    final append = isTv ? 'content_ratings' : 'release_dates';

    final response = await dio.get(
      path,
      queryParameters: {'append_to_response': append},
    );

    if (response.statusCode != 200) {
      throw Exception('${mediaType.name} with id: $id not found');
    }

    final data = response.data as Map<String, dynamic>;
    var item = isTv
        ? MovieMapper.tvDetailsToEntity(
            TvDetails.fromJson(data),
            certification: _extractTvCertification(data),
          )
        : MovieMapper.movieDetailsToEntity(
            MovieDetails.fromJson(data),
            certification: _extractMovieCertification(data),
          );

    if (item.overview.trim().isEmpty && language != AppLanguage.en) {
      try {
        final fallbackResponse = await dio.get(
          path,
          queryParameters: {'language': AppLanguage.en.tmdbCode},
        );
        final fallbackOverview = (fallbackResponse.data['overview'] ?? '').toString().trim();
        if (fallbackOverview.isNotEmpty) {
          item = item.copyWith(overview: fallbackOverview);
        }
      } catch (_) {
        // Keep empty overview if fallback fails
      }
    }

    return item;
  }

  @override
  Future<List<Movie>> searchMovies(
    String query, {
    MediaType mediaType = MediaType.movie,
  }) {
    if (query.trim().isEmpty) return Future.value([]);
    final path = mediaType == MediaType.tv ? '/search/tv' : '/search/movie';
    return _fetchListWithFallback(
      path: path,
      mediaType: mediaType,
      queryParameters: {'query': query},
      requirePoster: false,
    );
  }

  @override
  Future<List<Movie>> getSimilarMovies(
    int id, {
    MediaType mediaType = MediaType.movie,
  }) {
    final path = mediaType == MediaType.tv ? '/tv/$id/similar' : '/movie/$id/similar';
    return _fetchListWithFallback(
      path: path,
      mediaType: mediaType,
    );
  }

  @override
  Future<List<Video>> getYoutubeVideosById(
    int id, {
    MediaType mediaType = MediaType.movie,
  }) async {
    final path = mediaType == MediaType.tv ? '/tv/$id/videos' : '/movie/$id/videos';
    var videos = await _fetchYoutubeVideos(path: path);

    if (videos.isEmpty && language != AppLanguage.en) {
      videos = await _fetchYoutubeVideos(
        path: path,
        overrideLanguage: AppLanguage.en.tmdbCode,
      );
    }

    videos.sort((a, b) {
      final aIsTrailer = a.name.toLowerCase().contains('trailer') ? 0 : 1;
      final bIsTrailer = b.name.toLowerCase().contains('trailer') ? 0 : 1;
      return aIsTrailer.compareTo(bIsTrailer);
    });

    return videos;
  }

  Future<List<Video>> _fetchYoutubeVideos({
    required String path,
    String? overrideLanguage,
  }) async {
    final response = await dio.get(
      path,
      queryParameters: overrideLanguage != null ? {'language': overrideLanguage} : null,
    );
    final moviedbVideosResponse = MoviedbVideosResponse.fromJson(response.data);
    final videos = <Video>[];

    for (final moviedbVideo in moviedbVideosResponse.results) {
      if (moviedbVideo.site == 'YouTube') {
        videos.add(VideoMapper.moviedbVideoToEntity(moviedbVideo));
      }
    }
    return videos;
  }
}
