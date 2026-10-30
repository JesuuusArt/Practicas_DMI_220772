import 'package:cinemapedia/config/constants/app_language.dart';
import 'package:cinemapedia/domain/entities/dubbing_actor.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/infrastructure/datasources/dubbing_datasource.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dubbingDatasourceProvider = Provider<DubbingDatasource>((ref) {
  return DubbingDatasource();
});

typedef DubbingQueryKey = ({
  int id,
  MediaType mediaType,
  String title,
  String originalTitle,
  String originalLanguage,
  AppLanguage language,
});

final dubbingByMovieProvider =
    FutureProvider.family<List<DubbingActor>, DubbingQueryKey>((ref, args) {
  final datasource = ref.watch(dubbingDatasourceProvider);
  final stubMovie = Movie(
    adult: false,
    backdropPath: '',
    genreIds: const [],
    id: args.id,
    originalLanguage: args.originalLanguage,
    originalTitle: args.originalTitle,
    overview: '',
    popularity: 0,
    posterPath: '',
    releaseDate: null,
    title: args.title,
    video: false,
    voteAverage: 0,
    voteCount: 0,
    mediaType: args.mediaType,
  );
  return datasource.getDubbingCast(
    movie: stubMovie,
    targetLanguage: args.language,
  );
});
