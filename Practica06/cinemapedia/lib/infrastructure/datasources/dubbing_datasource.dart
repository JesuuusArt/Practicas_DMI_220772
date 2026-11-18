import 'package:cinemapedia/config/constants/app_language.dart';
import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/entities/dubbing_actor.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:dio/dio.dart';

class DubbingDatasource {
  late final Dio _wikiDio;
  late final Dio _tmdbDio;

  DubbingDatasource() {
    _wikiDio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 8),
        receiveTimeout: const Duration(seconds: 10),
        headers: const {'User-Agent': 'CinemapediaApp/1.0'},
      ),
    );
    _tmdbDio = Dio(
      BaseOptions(
        baseUrl: 'https://api.themoviedb.org/3',
        connectTimeout: const Duration(seconds: 6),
        receiveTimeout: const Duration(seconds: 6),
      ),
    );
  }

  Future<List<DubbingActor>> getDubbingCast({
    required Movie movie,
    required AppLanguage targetLanguage,
  }) async {
    // If the app language matches the movie's original language, no foreign dub is needed.
    if (movie.originalLanguage.toLowerCase() == targetLanguage.code.toLowerCase()) {
      return [];
    }

    List<DubbingActor> actors = [];

    if (targetLanguage == AppLanguage.es) {
      actors = await _fetchFromDoblajeFandom(movie);
    }

    if (actors.isEmpty) {
      actors = await _fetchFromDubDbFandom(movie, targetLanguage);
    }

    if (actors.isEmpty) return [];

    return _enrichPhotosFromTmdb(actors);
  }

  Future<List<DubbingActor>> _fetchFromDoblajeFandom(Movie movie) async {
    const baseUrl = 'https://doblaje.fandom.com/es/api.php';
    final candidates = <String>{
      if (movie.title.trim().isNotEmpty) movie.title.trim(),
      if (movie.originalTitle.trim().isNotEmpty) movie.originalTitle.trim(),
    };

    for (final query in candidates) {
      try {
        final searchRes = await _wikiDio.get(
          baseUrl,
          queryParameters: {
            'action': 'opensearch',
            'search': query,
            'limit': 6,
            'namespace': 0,
            'format': 'json',
          },
        );
        final list = searchRes.data as List<dynamic>;
        if (list.length < 2) continue;
        final titles = (list[1] as List<dynamic>).map((e) => e.toString()).toList();
        if (titles.isEmpty) continue;

        final pageTitle = _pickBestDoblajeTitle(titles, query);
        if (pageTitle == null) continue;

        final parseRes = await _wikiDio.get(
          baseUrl,
          queryParameters: {
            'action': 'parse',
            'page': pageTitle,
            'prop': 'wikitext',
            'format': 'json',
          },
        );
        final wikitext =
            parseRes.data?['parse']?['wikitext']?['*']?.toString() ?? '';
        if (wikitext.isEmpty) continue;

        final parsed = parseDoblajeWikitext(wikitext);
        if (parsed.isNotEmpty) return parsed;
      } catch (_) {
        continue;
      }
    }
    return [];
  }

  String? _pickBestDoblajeTitle(List<String> titles, String query) {
    final lowerQuery = query.toLowerCase();
    for (final title in titles) {
      final lower = title.toLowerCase();
      if (lower == lowerQuery &&
          !lower.contains('franquicia') &&
          !lower.contains('anexo:')) {
        return title;
      }
    }
    for (final title in titles) {
      final lower = title.toLowerCase();
      if (!lower.contains('franquicia') &&
          !lower.contains('anexo:') &&
          !lower.contains('videojuego')) {
        return title;
      }
    }
    return titles.first;
  }

  Future<List<DubbingActor>> _fetchFromDubDbFandom(
    Movie movie,
    AppLanguage targetLanguage,
  ) async {
    const baseUrl = 'https://dubdb.fandom.com/api.php';
    final candidates = <String>{
      if (movie.originalTitle.trim().isNotEmpty) movie.originalTitle.trim(),
      if (movie.title.trim().isNotEmpty) movie.title.trim(),
    };

    for (final query in candidates) {
      try {
        final searchRes = await _wikiDio.get(
          baseUrl,
          queryParameters: {
            'action': 'opensearch',
            'search': query,
            'limit': 5,
            'namespace': 0,
            'format': 'json',
          },
        );
        final list = searchRes.data as List<dynamic>;
        if (list.length < 2) continue;
        final titles = (list[1] as List<dynamic>).map((e) => e.toString()).toList();
        if (titles.isEmpty) continue;

        final basePage = titles.firstWhere(
          (t) => !t.contains('(') && t.toLowerCase() == query.toLowerCase(),
          orElse: () => titles.firstWhere(
            (t) => !t.contains('('),
            orElse: () => titles.first,
          ),
        );

        final linksRes = await _wikiDio.get(
          baseUrl,
          queryParameters: {
            'action': 'parse',
            'page': basePage,
            'prop': 'links',
            'format': 'json',
          },
        );
        final linksRaw =
            linksRes.data?['parse']?['links'] as List<dynamic>? ?? const [];
        final links = linksRaw
            .map((e) => (e is Map ? e['*']?.toString() : null) ?? '')
            .where((e) => e.isNotEmpty)
            .toList();

        final dubPage = _findMatchingDubDbPage(links, targetLanguage);
        if (dubPage == null) continue;

        final parseRes = await _wikiDio.get(
          baseUrl,
          queryParameters: {
            'action': 'parse',
            'page': dubPage,
            'prop': 'wikitext',
            'format': 'json',
          },
        );
        final wikitext =
            parseRes.data?['parse']?['wikitext']?['*']?.toString() ?? '';
        if (wikitext.isEmpty) continue;

        final parsed = parseDubDbWikitext(wikitext);
        if (parsed.isNotEmpty) return parsed;
      } catch (_) {
        continue;
      }
    }
    return [];
  }

  String? _findMatchingDubDbPage(List<String> links, AppLanguage language) {
    final patterns = switch (language) {
      AppLanguage.es => [
          '(latin american spanish)',
          '(spanish)',
          '(european spanish)',
        ],
      AppLanguage.en => ['(english)'],
      AppLanguage.fr => [
          '(european french)',
          '(french)',
          '(canadian french)',
        ],
      AppLanguage.de => ['(german)'],
      AppLanguage.zh => [
          '(mandarin)',
          '(taiwanese mandarin)',
          '(chinese)',
          '(cantonese)',
        ],
      AppLanguage.ar => [
          '(standard arabic',
          '(arabic',
          '(egyptian arabic',
        ],
    };

    for (final pattern in patterns) {
      for (final link in links) {
        if (link.toLowerCase().contains(pattern)) {
          return link;
        }
      }
    }
    return null;
  }

  List<DubbingActor> parseDoblajeWikitext(String wikitext) {
    final sectionMatch = RegExp(
      r'==\s*Reparto\s*==([\s\S]*?)(?:\n==[^=]|$)',
      caseSensitive: false,
    ).firstMatch(wikitext);

    final section = sectionMatch?.group(1) ?? wikitext;
    final tableMatch = RegExp(r'\{\|([\s\S]*?)\|\}').firstMatch(section);
    if (tableMatch == null) return [];

    final tableBody = tableMatch.group(1)!;
    final rows = tableBody.split(RegExp(r'\n\|-.*'));

    int charCol = 1;
    int origCol = 2;
    int dubCol = 3;
    bool headersDetected = false;

    final result = <DubbingActor>[];
    final seen = <String>{};

    for (final row in rows) {
      final headerLines = row
          .split('\n')
          .where((l) => l.trimLeft().startsWith('!'))
          .toList();
      if (headerLines.isNotEmpty && !headersDetected) {
        final headers = headerLines
            .expand((l) => l.replaceFirst(RegExp(r'^!'), '').split('!!'))
            .map((h) => _cleanWikiText(h.split('|').last).toLowerCase())
            .toList();
        for (int i = 0; i < headers.length; i++) {
          final h = headers[i];
          if (h.contains('personaje')) charCol = i;
          if (h.contains('original')) origCol = i;
          if (h.contains('doblaje')) dubCol = i;
        }
        headersDetected = true;
        continue;
      }

      if (row.contains('colspan')) continue;

      final cells = _extractTableCells(row);
      if (cells.length <= dubCol) continue;

      final character = _cleanWikiText(cells[charCol]);
      final originalActor =
          origCol < cells.length ? _cleanWikiText(cells[origCol]) : '';
      final dubActor = _cleanWikiText(cells[dubCol]);

      if (dubActor.isEmpty ||
          dubActor == '?' ||
          dubActor == '—' ||
          dubActor.toLowerCase().contains('por confirmar') ||
          dubActor.toLowerCase().contains('archivo')) {
        continue;
      }

      final dedupeKey = '$dubActor::$character';
      if (!seen.add(dedupeKey)) continue;

      result.add(
        DubbingActor(
          name: dubActor,
          character: character,
          originalActor: originalActor.isEmpty ? null : originalActor,
          source: 'Doblaje Wiki',
        ),
      );

      if (result.length >= 20) break;
    }

    return result;
  }

  List<DubbingActor> parseDubDbWikitext(String wikitext) {
    final result = <DubbingActor>[];
    final seen = <String>{};

    final templateMatches = RegExp(
      r'\{\{cast list/character\|([^\}]+)\}\}',
      caseSensitive: false,
    ).allMatches(wikitext);

    for (final match in templateMatches) {
      final body = match.group(1) ?? '';
      final lines = body.split('|');
      if (lines.isEmpty) continue;

      final character = _cleanWikiText(lines.first);
      String actorName = '';

      for (final part in lines.skip(1)) {
        final trimmed = part.trim();
        if (trimmed.toLowerCase().startsWith('actor')) {
          final eqIdx = trimmed.indexOf('=');
          if (eqIdx != -1) {
            actorName = _cleanWikiText(trimmed.substring(eqIdx + 1));
            break;
          }
        }
      }

      if (actorName.isEmpty || actorName == '?' || actorName == '—') continue;
      final dedupeKey = '$actorName::$character';
      if (!seen.add(dedupeKey)) continue;

      result.add(
        DubbingActor(
          name: actorName,
          character: character,
          source: 'DubDB',
        ),
      );
      if (result.length >= 20) break;
    }

    if (result.isNotEmpty) return result;

    // Fallback to generic wiki table parsing
    final tableMatch = RegExp(r'\{\|([\s\S]*?)\|\}').firstMatch(wikitext);
    if (tableMatch == null) return [];

    for (final row in tableMatch.group(1)!.split(RegExp(r'\n\|-.*'))) {
      if (row.contains('!') || row.contains('colspan')) continue;
      final cells = _extractTableCells(row);
      if (cells.length < 2) continue;

      final character = _cleanWikiText(cells[0]);
      final actorName = _cleanWikiText(cells[1]);
      if (actorName.isEmpty || actorName == '?') continue;

      final dedupeKey = '$actorName::$character';
      if (!seen.add(dedupeKey)) continue;

      result.add(
        DubbingActor(
          name: actorName,
          character: character,
          source: 'DubDB',
        ),
      );
      if (result.length >= 20) break;
    }

    return result;
  }

  List<String> _extractTableCells(String row) {
    final cells = <String>[];
    for (final rawLine in row.split('\n')) {
      final line = rawLine.trim();
      if (!line.startsWith('|')) continue;
      final content = line.substring(1);
      for (final part in content.split('||')) {
        // Strip cell styling attributes like `style="padding:0;" |value`
        final pipeOutsideLink = _splitStyleAttr(part);
        cells.add(pipeOutsideLink);
      }
    }
    return cells;
  }

  String _splitStyleAttr(String cell) {
    final trimmed = cell.trim();
    final idx = trimmed.indexOf('|');
    if (idx == -1) return trimmed;
    final before = trimmed.substring(0, idx);
    // Only treat `|` as style separator if `[[` doesn't appear before it
    if (!before.contains('[[') && before.contains('=')) {
      return trimmed.substring(idx + 1).trim();
    }
    return trimmed;
  }

  String _cleanWikiText(String raw) {
    var text = raw;
    text = text.replaceAll(RegExp(r'<ref[^>]*>[\s\S]*?<\/ref>', caseSensitive: false), '');
    text = text.replaceAll(RegExp(r'<ref[^>]*\/>', caseSensitive: false), '');
    text = text.replaceAll(RegExp(r'<small>[\s\S]*?<\/small>', caseSensitive: false), '');
    text = text.replaceAll(RegExp(r'<br\s*\/?>', caseSensitive: false), ' ');
    text = text.replaceAll(RegExp(r'<[^>]+>'), '');
    text = text.replaceAll(RegExp(r'\[\[(?:Archivo|File|Image):[^\]]+\]\]', caseSensitive: false), '');
    text = text.replaceAll(RegExp(r'\{\{[^}]*\}\}'), '');
    text = text.replaceAllMapped(
      RegExp(r'\[\[([^|\]]+)\|([^\]]+)\]\]'),
      (m) => m.group(2) ?? '',
    );
    text = text.replaceAllMapped(
      RegExp(r'\[\[([^\]]+)\]\]'),
      (m) => m.group(1) ?? '',
    );
    text = text.replaceAll("'''", '').replaceAll("''", '');
    text = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    return text;
  }

  Future<List<DubbingActor>> _enrichPhotosFromTmdb(
    List<DubbingActor> actors,
  ) async {
    final apiKey = Environment.theMovieDbKey;
    if (apiKey.isEmpty || apiKey == 'No hay api key') return actors;

    final topCount = actors.length > 10 ? 10 : actors.length;
    final enrichedTop = await Future.wait(
      actors.take(topCount).map((actor) async {
        try {
          final res = await _tmdbDio.get(
            '/search/person',
            queryParameters: {
              'api_key': apiKey,
              'query': actor.name,
            },
          );
          final results = res.data?['results'] as List<dynamic>? ?? const [];
          if (results.isNotEmpty) {
            final path = results.first['profile_path']?.toString() ?? '';
            if (path.isNotEmpty) {
              return actor.copyWith(
                profilePath: 'https://image.tmdb.org/t/p/w500$path',
              );
            }
          }
        } catch (_) {
          // Ignore single photo lookup failure
        }
        return actor;
      }),
    );

    return [
      ...enrichedTop,
      ...actors.skip(topCount),
    ];
  }
}
