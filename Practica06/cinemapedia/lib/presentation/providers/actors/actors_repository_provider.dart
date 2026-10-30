import 'package:cinemapedia/infrastructure/datasources/actor_moviedb_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/actor_repository_impl.dart';
import 'package:cinemapedia/presentation/providers/settings/settings_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final actorsRepositoryProvider = Provider((ref) {
  final language = ref.watch(settingsProvider.select((s) => s.language));
  return ActorRepositoryImpl(ActorMovieDbDatasource(language: language));
});
