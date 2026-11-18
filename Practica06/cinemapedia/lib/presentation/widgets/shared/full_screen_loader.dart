import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FullScreenLoader extends ConsumerWidget {
  const FullScreenLoader({super.key});

  Stream<String> _getLoadingMessages(List<String> messages) {
    return Stream.periodic(const Duration(milliseconds: 1200), (step) {
      return messages[step % messages.length];
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);
    final isSeries = ref.watch(settingsProvider.select((s) => s.isSeries));
    final messages = l10n.loadingMessages(isSeries: isSeries);
    final missingKey = Environment.theMovieDbKey.isEmpty ||
        Environment.theMovieDbKey == 'No hay api key';

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppTheme.slateCard,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.crimsonAccent.withValues(alpha: 0.35),
                ),
              ),
              alignment: Alignment.center,
              child: const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2.8,
                  color: AppTheme.crimsonAccent,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              l10n.pleaseWait,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            StreamBuilder<String>(
              stream: _getLoadingMessages(messages),
              builder: (context, snapshot) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Text(
                    snapshot.data ?? l10n.loadingDefault,
                    key: ValueKey(snapshot.data ?? l10n.loadingDefault),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppTheme.textSecondary),
                  ),
                );
              },
            ),
            if (missingKey) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.crimsonAccent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.crimsonAccent),
                ),
                child: Text(
                  l10n.apiKeyMissingWarning,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
