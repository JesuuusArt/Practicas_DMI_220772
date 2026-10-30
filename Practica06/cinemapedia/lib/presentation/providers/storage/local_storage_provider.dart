import 'package:cinemapedia/infrastructure/datasources/shared_preferences_local_storage_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/local_storage_repository_impl.dart';
import 'package:cinemapedia/presentation/providers/settings/settings_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localStorageRepositoryProvider = Provider((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocalStorageRepositoryImpl(
    SharedPreferencesLocalStorageDatasource(prefs: prefs),
  );
});
