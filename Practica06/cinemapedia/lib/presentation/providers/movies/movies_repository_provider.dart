import 'package:cinemapedia/infrastructure/datasources/moviedb_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/movie_repository_impl.dart';
import 'package:cinemapedia/presentation/providers/settings/settings_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final movieRepositoryProvider = Provider((ref) {
  final language = ref.watch(settingsProvider.select((s) => s.language));
  return MovieRepositoryImpl(MoviedbDatasource(language: language));
});
