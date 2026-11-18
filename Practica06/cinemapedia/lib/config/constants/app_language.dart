enum AppLanguage {
  es(
    code: 'es',
    tmdbCode: 'es-MX',
    countryCode: 'MX',
    intlLocale: 'es',
    nativeName: 'Español',
    badge: 'ES',
  ),
  en(
    code: 'en',
    tmdbCode: 'en-US',
    countryCode: 'US',
    intlLocale: 'en',
    nativeName: 'English',
    badge: 'EN',
  ),
  fr(
    code: 'fr',
    tmdbCode: 'fr-FR',
    countryCode: 'FR',
    intlLocale: 'fr',
    nativeName: 'Français',
    badge: 'FR',
  ),
  de(
    code: 'de',
    tmdbCode: 'de-DE',
    countryCode: 'DE',
    intlLocale: 'de',
    nativeName: 'Deutsch',
    badge: 'DE',
  ),
  zh(
    code: 'zh',
    tmdbCode: 'zh-CN',
    countryCode: 'CN',
    intlLocale: 'zh',
    nativeName: '中文',
    badge: 'ZH',
  ),
  ar(
    code: 'ar',
    tmdbCode: 'ar-SA',
    countryCode: 'SA',
    intlLocale: 'ar',
    nativeName: 'العربية',
    badge: 'AR',
  );

  final String code;
  final String tmdbCode;
  final String countryCode;
  final String intlLocale;
  final String nativeName;
  final String badge;

  const AppLanguage({
    required this.code,
    required this.tmdbCode,
    required this.countryCode,
    required this.intlLocale,
    required this.nativeName,
    required this.badge,
  });

  static AppLanguage fromCode(String? code) {
    return AppLanguage.values.firstWhere(
      (lang) => lang.code == code || lang.tmdbCode == code,
      orElse: () => AppLanguage.es,
    );
  }
}
