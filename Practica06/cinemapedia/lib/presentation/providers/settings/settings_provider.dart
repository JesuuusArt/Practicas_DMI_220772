import 'package:cinemapedia/config/constants/app_language.dart';
import 'package:cinemapedia/config/l10n/app_localizations.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden in main()');
});

class AppSettingsState {
  final AppLanguage language;
  final MediaType contentType;

  const AppSettingsState({
    required this.language,
    required this.contentType,
  });

  bool get isSeries => contentType == MediaType.tv;

  AppSettingsState copyWith({
    AppLanguage? language,
    MediaType? contentType,
  }) =>
      AppSettingsState(
        language: language ?? this.language,
        contentType: contentType ?? this.contentType,
      );
}

class SettingsNotifier extends StateNotifier<AppSettingsState> {
  static const _languageKey = 'cinemapedia_language_v1';
  static const _contentTypeKey = 'cinemapedia_content_type_v1';

  final SharedPreferences prefs;

  SettingsNotifier({required this.prefs})
      : super(
          AppSettingsState(
            language: AppLanguage.fromCode(prefs.getString(_languageKey)),
            contentType: MediaType.fromString(prefs.getString(_contentTypeKey)),
          ),
        );

  Future<void> setLanguage(AppLanguage language) async {
    if (state.language == language) return;
    await prefs.setString(_languageKey, language.code);
    state = state.copyWith(language: language);
  }

  Future<void> setContentType(MediaType contentType) async {
    if (state.contentType == contentType) return;
    await prefs.setString(_contentTypeKey, contentType.name);
    state = state.copyWith(contentType: contentType);
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AppSettingsState>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return SettingsNotifier(prefs: prefs);
});

final l10nProvider = Provider<AppLocalizations>((ref) {
  final language = ref.watch(settingsProvider.select((s) => s.language));
  return AppLocalizations(language);
});
