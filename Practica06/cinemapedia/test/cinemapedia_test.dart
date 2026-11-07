import 'dart:convert';
import 'dart:typed_data';

import 'package:cinemapedia/config/constants/app_language.dart';
import 'package:cinemapedia/config/l10n/app_localizations.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/infrastructure/datasources/dubbing_datasource.dart';
import 'package:cinemapedia/infrastructure/datasources/moviedb_datasource.dart';
import 'package:cinemapedia/infrastructure/datasources/shared_preferences_local_storage_datasource.dart';
import 'package:cinemapedia/main.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/screens/movies/home_screen.dart';
import 'package:cinemapedia/presentation/widgets/movies/movies_slideshow.dart';
import 'package:cinemapedia/presentation/widgets/shared/app_drawer.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAdapter implements HttpClientAdapter {
  final Future<ResponseBody> Function(RequestOptions options) handler;
  _FakeAdapter(this.handler);

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) =>
      handler(options);
}

ResponseBody _jsonResponse(Map<String, dynamic> data, {int statusCode = 200}) {
  return ResponseBody.fromString(
    jsonEncode(data),
    statusCode,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}

Movie _sampleMovie({
  int id = 1,
  String title = 'Inception',
  String overview = 'Dreams within dreams.',
  MediaType mediaType = MediaType.movie,
}) {
  return Movie(
    adult: false,
    backdropPath: '',
    genreIds: const ['Action'],
    id: id,
    originalLanguage: 'en',
    originalTitle: title,
    overview: overview,
    popularity: 100,
    posterPath: '',
    releaseDate: DateTime(2024, 5, 10),
    title: title,
    video: false,
    voteAverage: 8.5,
    voteCount: 1000,
    mediaType: mediaType,
  );
}

void main() {
  test('All 6 languages provide non-empty translations and student ID 220772', () {
    for (final lang in AppLanguage.values) {
      final l10n = AppLocalizations(lang);
      expect(l10n.navHome.isNotEmpty, isTrue);
      expect(l10n.navPopular.isNotEmpty, isTrue);
      expect(l10n.navFavorites.isNotEmpty, isTrue);
      expect(l10n.settingsTitle.isNotEmpty, isTrue);
      expect(l10n.moviesOption.isNotEmpty, isTrue);
      expect(l10n.seriesOption.isNotEmpty, isTrue);
      expect(l10n.languageSection.isNotEmpty, isTrue);
      expect(l10n.ratingAgeLabel.isNotEmpty, isTrue);
      expect(l10n.dubbingCastTitle.isNotEmpty, isTrue);
      expect(l10n.studentId, '220772');
      expect(l10n.studentIdLabel.contains('220772'), isTrue);
    }
  });

  test('DubbingDatasource parses Doblaje Wiki and DubDB wikitext tables cleanly', () {
    final ds = DubbingDatasource();

    const doblajeWiki = '''
==Reparto==
{|
! width="5%" |Imagen
!Personaje
!Actor original
!Actor de doblaje
|-
| style="padding:0;" |[[Archivo:Dominick.png|75px]]
|[[Dom Cobb|Dominick "Dom" Cobb]]
|[[Leonardo DiCaprio]]
|[[José Antonio Macías]]
|}
''';
    final esCast = ds.parseDoblajeWikitext(doblajeWiki);
    expect(esCast.length, 1);
    expect(esCast.first.name, 'José Antonio Macías');
    expect(esCast.first.character, 'Dominick "Dom" Cobb');
    expect(esCast.first.originalActor, 'Leonardo DiCaprio');

    const dubDbWiki = '''
==Cast==
{{cast list/start}}
{{cast list/character|Woody
|actor = [[Jean-Philippe Puymartin]]
}}
{{cast list/character|Buzz l'Éclair
|actor = [[Richard Darbois]]
}}
|}
''';
    final frCast = ds.parseDubDbWikitext(dubDbWiki);
    expect(frCast.length, 2);
    expect(frCast.first.name, 'Jean-Philippe Puymartin');
    expect(frCast.first.character, 'Woody');
    expect(frCast[1].name, 'Richard Darbois');
  });

  test('SettingsNotifier persists language and contentType across restarts',
      () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final container1 = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container1.dispose);

    expect(container1.read(settingsProvider).language, AppLanguage.es);
    expect(container1.read(settingsProvider).contentType, MediaType.movie);

    await container1.read(settingsProvider.notifier).setLanguage(AppLanguage.de);
    await container1.read(settingsProvider.notifier).setContentType(MediaType.tv);

    final container2 = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container2.dispose);

    expect(container2.read(settingsProvider).language, AppLanguage.de);
    expect(container2.read(settingsProvider).contentType, MediaType.tv);
  });

  test('SharedPreferencesLocalStorageDatasource persists movies and series separately',
      () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final ds1 = SharedPreferencesLocalStorageDatasource(prefs: prefs);

    final movie = _sampleMovie(id: 10, mediaType: MediaType.movie);
    final series = _sampleMovie(id: 10, title: 'Dark', mediaType: MediaType.tv);

    await ds1.toggleFavorite(movie);
    await ds1.toggleFavorite(series);

    final ds2 = SharedPreferencesLocalStorageDatasource(prefs: prefs);
    expect(await ds2.isMovieFavorite(10, mediaType: MediaType.movie), isTrue);
    expect(await ds2.isMovieFavorite(10, mediaType: MediaType.tv), isTrue);

    await ds2.toggleFavorite(movie);
    expect(await ds2.isMovieFavorite(10, mediaType: MediaType.movie), isFalse);
    expect(await ds2.isMovieFavorite(10, mediaType: MediaType.tv), isTrue);

    final savedSeries = await ds2.loadMovies(mediaType: MediaType.tv);
    expect(savedSeries.length, 1);
    expect(savedSeries.first.title, 'Dark');
  });

  test('MoviedbDatasource extracts country certification with NR fallback and English overview fallback',
      () async {
    final ds = MoviedbDatasource(language: AppLanguage.de);
    ds.dio.httpClientAdapter = _FakeAdapter((options) async {
      final lang = options.queryParameters['language'] ?? ds.dio.options.queryParameters['language'];
      if (options.path == '/movie/42') {
        if (lang == 'en-US') {
          return _jsonResponse({
            'id': 42,
            'title': 'Sample',
            'overview': 'English fallback overview',
            'genres': [],
          });
        }
        return _jsonResponse({
          'id': 42,
          'title': 'Beispiel',
          'overview': '',
          'genres': [
            {'id': 1, 'name': 'Drama'}
          ],
          'release_date': '2024-01-01',
          'release_dates': {
            'results': [
              {
                'iso_3166_1': 'DE',
                'release_dates': [
                  {'certification': '12', 'type': 3}
                ]
              }
            ]
          }
        });
      }
      if (options.path == '/tv/99') {
        return _jsonResponse({
          'id': 99,
          'name': 'Serie Ohne Rating',
          'overview': 'Beschreibung',
          'genres': [],
          'first_air_date': '2023-03-15',
          'content_ratings': {'results': []}
        });
      }
      return _jsonResponse({});
    });

    final movie = await ds.getMovieById('42', mediaType: MediaType.movie);
    expect(movie.certification, 'FSK 12');
    expect(movie.overview, 'English fallback overview');

    final series = await ds.getMovieById('99', mediaType: MediaType.tv);
    expect(series.certification, 'NR');
    expect(series.mediaType, MediaType.tv);
  });

  testWidgets('Arabic language keeps Directionality strictly LTR', (tester) async {
    SharedPreferences.setMockInitialValues({
      'cinemapedia_language_v1': 'ar',
    });
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const MainApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    final dir = tester.widget<Directionality>(find.byType(Directionality).first);
    expect(dir.textDirection, TextDirection.ltr);

    // Advance past splash timer and MoviesNotifier 250ms throttle timers
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pump(const Duration(milliseconds: 400));
  });

  testWidgets('MoviesSlideshow shows title, overview, dots and arrow navigation works',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final movies = [
      _sampleMovie(id: 1, title: 'Movie One', overview: 'First short description'),
      _sampleMovie(id: 2, title: 'Movie Two', overview: 'Second short description'),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: MaterialApp(
          home: Scaffold(
            body: MoviesSlideshow(movies: movies),
          ),
        ),
      ),
    );

    expect(find.text('Movie One'), findsOneWidget);
    expect(find.text('First short description'), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right_rounded), findsOneWidget);
    expect(find.byIcon(Icons.chevron_left_rounded), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chevron_right_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Movie Two'), findsOneWidget);
    expect(find.text('Second short description'), findsOneWidget);
  });

  testWidgets('Menu button on HomeView opens AppDrawer', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final sample = _sampleMovie(id: 7, title: 'Sample Movie');

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          nowPlayingMoviesProvider.overrideWith((ref) => MoviesNotifier(
                fetchMoreMovies: ({int page = 1}) async => [sample],
              )..loadNextPage()),
          popularMoviesProvider.overrideWith((ref) => MoviesNotifier(
                fetchMoreMovies: ({int page = 1}) async => [sample],
              )..loadNextPage()),
          topRatedMoviesProvider.overrideWith((ref) => MoviesNotifier(
                fetchMoreMovies: ({int page = 1}) async => [sample],
              )..loadNextPage()),
          upcomingMoviesProvider.overrideWith((ref) => MoviesNotifier(
                fetchMoreMovies: ({int page = 1}) async => [sample],
              )..loadNextPage()),
        ],
        child: const MaterialApp(
          home: HomeScreen(pageIndex: 0),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byIcon(Icons.menu_rounded), findsOneWidget);

    await tester.tap(find.byIcon(Icons.menu_rounded));
    await tester.pumpAndSettle();

    expect(find.byType(AppDrawer), findsOneWidget);
  });
}
