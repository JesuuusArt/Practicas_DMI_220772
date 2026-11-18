import 'dart:convert';

import 'package:cinemapedia/domain/datasources/local_storage_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesLocalStorageDatasource extends LocalStorageDatasource {
  static const _moviesKey = 'cinemapedia_favorites_movie_v1';
  static const _tvKey = 'cinemapedia_favorites_tv_v1';

  final SharedPreferences prefs;

  SharedPreferencesLocalStorageDatasource({required this.prefs});

  String _keyFor(MediaType mediaType) =>
      mediaType == MediaType.tv ? _tvKey : _moviesKey;

  List<Movie> _readList(MediaType mediaType) {
    final raw = prefs.getString(_keyFor(mediaType));
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(Movie.fromJson)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _writeList(MediaType mediaType, List<Movie> items) async {
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_keyFor(mediaType), encoded);
  }

  @override
  Future<bool> isMovieFavorite(
    int movieId, {
    MediaType mediaType = MediaType.movie,
  }) async {
    final items = _readList(mediaType);
    return items.any((item) => item.id == movieId);
  }

  @override
  Future<void> toggleFavorite(Movie movie) async {
    final items = _readList(movie.mediaType);
    final existsIndex = items.indexWhere((item) => item.id == movie.id);

    if (existsIndex >= 0) {
      items.removeAt(existsIndex);
    } else {
      items.insert(0, movie);
    }

    await _writeList(movie.mediaType, items);
  }

  @override
  Future<List<Movie>> loadMovies({
    int limit = 10,
    int offset = 0,
    MediaType mediaType = MediaType.movie,
  }) async {
    final items = _readList(mediaType);
    if (offset >= items.length) return [];
    final end = (offset + limit) > items.length ? items.length : (offset + limit);
    return items.sublist(offset, end);
  }
}
