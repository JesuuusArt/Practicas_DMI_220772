import 'package:cinemapedia/config/constants/app_language.dart';

class AppLocalizations {
  final AppLanguage language;

  const AppLocalizations(this.language);

  String get appName => 'Cinemapedia';

  String get studentName => 'Jesus Alejandro Artiaga Morales';
  String get studentId => '220772';
  String get studentIdLabel => _t(
        es: 'Matrícula: 220772',
        en: 'Student ID: 220772',
        fr: 'Matricule : 220772',
        de: 'Matrikelnr.: 220772',
        zh: '学号: 220772',
        ar: 'الرقم الجامعي: 220772',
      );

  String get splashTagline => _t(
        es: 'Tu universo de cine y series',
        en: 'Your universe of movies & series',
        fr: 'Votre univers de films et séries',
        de: 'Dein Universum für Filme & Serien',
        zh: '你的电影与剧集世界',
        ar: 'عالمك للأفلام والمسلسلات',
      );

  // Navigation
  String get navHome => _t(
        es: 'Inicio',
        en: 'Home',
        fr: 'Accueil',
        de: 'Start',
        zh: '首页',
        ar: 'الرئيسية',
      );

  String get navPopular => _t(
        es: 'Populares',
        en: 'Popular',
        fr: 'Populaires',
        de: 'Beliebt',
        zh: '热门',
        ar: 'الشائعة',
      );

  String get navFavorites => _t(
        es: 'Favoritos',
        en: 'Favorites',
        fr: 'Favoris',
        de: 'Favoriten',
        zh: '收藏',
        ar: 'المفضلة',
      );

  // Home sections - Movies
  String get nowPlayingTitle => _t(
        es: 'En cines',
        en: 'In theaters',
        fr: 'Au cinéma',
        de: 'Im Kino',
        zh: '正在热映',
        ar: 'في السينما',
      );

  String get nowPlayingSubtitle => _t(
        es: 'Estrenos',
        en: 'Now playing',
        fr: 'À l\'affiche',
        de: 'Aktuell',
        zh: '热映中',
        ar: 'يعرض الآن',
      );

  String get upcomingTitle => _t(
        es: 'Próximamente',
        en: 'Upcoming',
        fr: 'Prochainement',
        de: 'Demnächst',
        zh: '即将上映',
        ar: 'قريباً',
      );

  String get upcomingSubtitle => _t(
        es: 'Muy pronto',
        en: 'Coming soon',
        fr: 'Bientôt',
        de: 'Bald im Kino',
        zh: '敬请期待',
        ar: 'قريباً جداً',
      );

  String get topRatedTitle => _t(
        es: 'Mejor calificadas',
        en: 'Top rated',
        fr: 'Mieux notés',
        de: 'Bestbewertet',
        zh: '高分佳作',
        ar: 'الأعلى تقييماً',
      );

  String get topRatedSubtitle => _t(
        es: 'Desde siempre',
        en: 'All time',
        fr: 'De tous les temps',
        de: 'Aller Zeiten',
        zh: '经典榜单',
        ar: 'على الإطلاق',
      );

  // Home sections - Series
  String get onTheAirTitle => _t(
        es: 'En emisión',
        en: 'On the air',
        fr: 'À l\'antenne',
        de: 'Aktuell im TV',
        zh: '正在播出',
        ar: 'يُعرض حالياً',
      );

  String get onTheAirSubtitle => _t(
        es: 'Nuevos episodios',
        en: 'New episodes',
        fr: 'Nouveaux épisodes',
        de: 'Neue Folgen',
        zh: '新剧集',
        ar: 'حلقات جديدة',
      );

  String get airingTodayTitle => _t(
        es: 'Al aire hoy',
        en: 'Airing today',
        fr: 'Diffusées aujourd\'hui',
        de: 'Heute im TV',
        zh: '今日播出',
        ar: 'يعرض اليوم',
      );

  String get airingTodaySubtitle => _t(
        es: 'Hoy',
        en: 'Today',
        fr: 'Aujourd\'hui',
        de: 'Heute',
        zh: '今天',
        ar: 'اليوم',
      );

  // Loader
  String get pleaseWait => _t(
        es: 'Espere por favor',
        en: 'Please wait',
        fr: 'Veuillez patienter',
        de: 'Bitte warten',
        zh: '请稍候',
        ar: 'يرجى الانتظار',
      );

  String get loadingDefault => _t(
        es: 'Cargando...',
        en: 'Loading...',
        fr: 'Chargement...',
        de: 'Wird geladen...',
        zh: '加载中...',
        ar: 'جاري التحميل...',
      );

  List<String> loadingMessages({required bool isSeries}) {
    if (isSeries) {
      return [
        _t(
          es: 'Cargando series',
          en: 'Loading series',
          fr: 'Chargement des séries',
          de: 'Serien werden geladen',
          zh: '正在加载剧集',
          ar: 'جاري تحميل المسلسلات',
        ),
        _t(
          es: 'Preparando maratón',
          en: 'Getting your binge ready',
          fr: 'Préparation du marathon',
          de: 'Serienmarathon wird vorbereitet',
          zh: '准备追剧清单',
          ar: 'تجهيز قائمة المشاهدة',
        ),
        _t(
          es: 'Cargando populares',
          en: 'Loading popular shows',
          fr: 'Chargement des séries populaires',
          de: 'Beliebte Serien werden geladen',
          zh: '加载热门剧集',
          ar: 'تحميل المسلسلات الشائعة',
        ),
        _t(
          es: 'Ya casi listo...',
          en: 'Almost ready...',
          fr: 'Presque prêt...',
          de: 'Fast fertig...',
          zh: '马上就好...',
          ar: 'اقتربنا من الانتهاء...',
        ),
      ];
    }

    return [
      _t(
        es: 'Cargando películas',
        en: 'Loading movies',
        fr: 'Chargement des films',
        de: 'Filme werden geladen',
        zh: '正在加载电影',
        ar: 'جاري تحميل الأفلام',
      ),
      _t(
        es: 'Preparando palomitas',
        en: 'Popping the popcorn',
        fr: 'Préparation du pop-corn',
        de: 'Popcorn wird gemacht',
        zh: '正在准备爆米花',
        ar: 'تحضير الفشار',
      ),
      _t(
        es: 'Cargando populares',
        en: 'Loading popular titles',
        fr: 'Chargement des titres populaires',
        de: 'Beliebte Titel werden geladen',
        zh: '加载热门影片',
        ar: 'تحميل العناوين الشائعة',
      ),
      _t(
        es: 'Ya casi listo...',
        en: 'Almost ready...',
        fr: 'Presque prêt...',
        de: 'Fast fertig...',
        zh: '马上就好...',
        ar: 'اقتربنا من الانتهاء...',
      ),
    ];
  }

  // Detail screen
  String get releaseLabel => _t(
        es: 'Estreno:',
        en: 'Release:',
        fr: 'Sortie :',
        de: 'Veröffentlichung:',
        zh: '上映日期:',
        ar: 'تاريخ العرض:',
      );

  String get firstAirLabel => _t(
        es: 'Primera emisión:',
        en: 'First aired:',
        fr: 'Première diffusion :',
        de: 'Erstausstrahlung:',
        zh: '首播日期:',
        ar: 'أول عرض:',
      );

  String get ratingAgeLabel => _t(
        es: 'Clasificación:',
        en: 'Rating:',
        fr: 'Classification :',
        de: 'Altersfreigabe:',
        zh: '分级:',
        ar: 'التصنيف العمري:',
      );

  String get noOverview => _t(
        es: 'Sin sinopsis disponible.',
        en: 'No overview available.',
        fr: 'Aucun synopsis disponible.',
        de: 'Keine Beschreibung verfügbar.',
        zh: '暂无简介。',
        ar: 'لا يوجد ملخص متاح.',
      );

  String get castTitle => _t(
        es: 'Reparto original',
        en: 'Original cast',
        fr: 'Distribution originale',
        de: 'Originalbesetzung',
        zh: '原版演员表',
        ar: 'طاقم التمثيل الأصلي',
      );

  String get dubbingCastTitle => _t(
        es: 'Reparto de doblaje',
        en: 'Dubbing cast',
        fr: 'Doublage',
        de: 'Synchronsprecher',
        zh: '配音演员表',
        ar: 'طاقم الدبلجة',
      );

  String voiceOfLabel(String originalActor) => _t(
        es: 'Voz de $originalActor',
        en: 'Dubbing $originalActor',
        fr: 'Voix de $originalActor',
        de: 'Stimme für $originalActor',
        zh: '为 $originalActor 配音',
        ar: 'صوت $originalActor',
      );

  String get sameAsOriginalDubbing => _t(
        es: 'El idioma seleccionado coincide con el idioma original.',
        en: 'Selected language matches the original audio language.',
        fr: 'La langue sélectionnée correspond à la langue originale.',
        de: 'Die ausgewählte Sprache entspricht der Originalsprache.',
        zh: '当前语言与原声语言一致。',
        ar: 'اللغة المختارة تطابق اللغة الأصلية.',
      );

  String noDubbingFound(String languageName) => _t(
        es: 'Sin registros públicos de doblaje al $languageName para este título.',
        en: 'No public $languageName dubbing credits found for this title.',
        fr: 'Aucun doublage public en $languageName trouvé pour ce titre.',
        de: 'Keine öffentlichen Synchronsprecher für $languageName gefunden.',
        zh: '暂未找到该作品的 $languageName 配音信息。',
        ar: 'لا توجد بيانات دبلجة عامة متاحة للغة $languageName.',
      );

  String get trailerTitle => _t(
        es: 'Tráiler y videos',
        en: 'Trailer & videos',
        fr: 'Bande-annonce et vidéos',
        de: 'Trailer & Videos',
        zh: '预告片与视频',
        ar: 'الإعلان والفيديوهات',
      );

  String get similarMoviesTitle => _t(
        es: 'Películas similares',
        en: 'Similar movies',
        fr: 'Films similaires',
        de: 'Ähnliche Filme',
        zh: '相似电影',
        ar: 'أفلام مشابهة',
      );

  String get similarSeriesTitle => _t(
        es: 'Series similares',
        en: 'Similar series',
        fr: 'Séries similaires',
        de: 'Ähnliche Serien',
        zh: '相似剧集',
        ar: 'مسلسلات مشابهة',
      );

  String get couldNotLoadSimilar => _t(
        es: 'No se pudieron cargar recomendaciones',
        en: 'Could not load recommendations',
        fr: 'Impossible de charger les recommandations',
        de: 'Empfehlungen konnten nicht geladen werden',
        zh: '无法加载推荐内容',
        ar: 'تعذر تحميل التوصيات',
      );

  // Search
  String searchHint({required bool isSeries}) => isSeries
      ? _t(
          es: 'Buscar series',
          en: 'Search series',
          fr: 'Rechercher des séries',
          de: 'Serien suchen',
          zh: '搜索剧集',
          ar: 'ابحث عن مسلسلات',
        )
      : _t(
          es: 'Buscar películas',
          en: 'Search movies',
          fr: 'Rechercher des films',
          de: 'Filme suchen',
          zh: '搜索电影',
          ar: 'ابحث عن أفلام',
        );

  String get searchEmptyPrompt => _t(
        es: 'Escribe un título para buscar',
        en: 'Type a title to search',
        fr: 'Saisissez un titre pour rechercher',
        de: 'Titel eingeben zum Suchen',
        zh: '输入标题开始搜索',
        ar: 'اكتب عنواناً للبحث',
      );

  String get searchNoResults => _t(
        es: 'Sin resultados encontrados',
        en: 'No results found',
        fr: 'Aucun résultat trouvé',
        de: 'Keine Ergebnisse gefunden',
        zh: '未找到相关结果',
        ar: 'لم يتم العثور على نتائج',
      );

  // Favorites
  String get noFavoritesTitle => _t(
        es: '¡Aún sin favoritos!',
        en: 'No favorites yet!',
        fr: 'Aucun favori pour le moment !',
        de: 'Noch keine Favoriten!',
        zh: '暂无收藏！',
        ar: 'لا توجد مفضلات بعد!',
      );

  String noFavoritesSubtitle({required bool isSeries}) => isSeries
      ? _t(
          es: 'No tienes series favoritas guardadas',
          en: 'You have no favorite series saved',
          fr: 'Vous n\'avez aucune série favorite enregistrée',
          de: 'Du hast keine Lieblingsserien gespeichert',
          zh: '你还没有收藏任何剧集',
          ar: 'ليس لديك مسلسلات مفضلة محفوظة',
        )
      : _t(
          es: 'No tienes películas favoritas guardadas',
          en: 'You have no favorite movies saved',
          fr: 'Vous n\'avez aucun film favori enregistré',
          de: 'Du hast keine Lieblingsfilme gespeichert',
          zh: '你还没有收藏任何电影',
          ar: 'ليس لديك أفلام مفضلة محفوظة',
        );

  String get startSearching => _t(
        es: 'Empieza a buscar',
        en: 'Start searching',
        fr: 'Commencer la recherche',
        de: 'Jetzt suchen',
        zh: '开始搜索',
        ar: 'ابدأ البحث',
      );

  // Drawer & Settings
  String get settingsTitle => _t(
        es: 'Configuración',
        en: 'Settings',
        fr: 'Paramètres',
        de: 'Einstellungen',
        zh: '设置',
        ar: 'الإعدادات',
      );

  String get contentSection => _t(
        es: 'Contenido',
        en: 'Content',
        fr: 'Contenu',
        de: 'Inhalt',
        zh: '内容类型',
        ar: 'المحتوى',
      );

  String get moviesOption => _t(
        es: 'Películas',
        en: 'Movies',
        fr: 'Films',
        de: 'Filme',
        zh: '电影',
        ar: 'أفلام',
      );

  String get seriesOption => _t(
        es: 'Series',
        en: 'Series',
        fr: 'Séries',
        de: 'Serien',
        zh: '剧集',
        ar: 'مسلسلات',
      );

  String get languageSection => _t(
        es: 'Idioma',
        en: 'Language',
        fr: 'Langue',
        de: 'Sprache',
        zh: '语言',
        ar: 'اللغة',
      );

  String get apiKeyMissingWarning => _t(
        es: 'Falta configurar THE_MOVIEDB_KEY en .env',
        en: 'Missing THE_MOVIEDB_KEY in .env',
        fr: 'THE_MOVIEDB_KEY manquant dans .env',
        de: 'THE_MOVIEDB_KEY fehlt in .env',
        zh: '.env 中缺少 THE_MOVIEDB_KEY',
        ar: 'مفتاح THE_MOVIEDB_KEY مفقود في .env',
      );

  String _t({
    required String es,
    required String en,
    required String fr,
    required String de,
    required String zh,
    required String ar,
  }) {
    switch (language) {
      case AppLanguage.es:
        return es;
      case AppLanguage.en:
        return en;
      case AppLanguage.fr:
        return fr;
      case AppLanguage.de:
        return de;
      case AppLanguage.zh:
        return zh;
      case AppLanguage.ar:
        return ar;
    }
  }
}
