import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static String get theMovieDbKey {
    if (!dotenv.isInitialized) return '';
    return dotenv.env['THE_MOVIEDB_KEY'] ?? '';
  }
}
