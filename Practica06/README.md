# Práctica 06: Cinemapedia — App de Películas y Series con TMDB, Doblajes y Multi-idioma

> **Materia:** Desarrollo Móvil Integral (DMI) — (100 Firmas)  
> **Estudiante:** Jesus Alejandro Artiaga Morales  
> **Matrícula:** 220772  
> **Docente:** M.T.I. Marco A. Ramírez Hernández  
> **Periodo:** Septiembre — Diciembre 2026  

---

<div align="center">
  <img src="../logoTI.jpeg" alt="Logo TI" width="380" />

  <br /><br />

  [![Portafolio GitHub Pages](https://img.shields.io/badge/🌐%20Portafolio%20en%20Vivo-GitHub%20Pages-06b6d4?style=for-the-badge&logo=github)](https://jesuuusart.github.io/Practicas_DMI_220772/)
  [![Diagrama Archify](https://img.shields.io/badge/🏛️%20Arquitectura%20Interactiva-Archify-FF2E54?style=for-the-badge&logo=diagramsdotnet)](https://jesuuusart.github.io/Practicas_DMI_220772/Practica06/Docs/Architecture/cinemapedia_architecture.html)
  [![Appetize.io](https://img.shields.io/badge/📱%20Probar%20en-Appetize.io-FF2E54?style=for-the-badge&logo=android)](https://appetize.io/app/b_74eu6kqcxeaywnsltfglnnysce)
  [![Flutter](https://img.shields.io/badge/Flutter-3.50.1-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.14.0-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
  [![Riverpod](https://img.shields.io/badge/Riverpod-2.6.1-blueviolet?style=for-the-badge)](https://riverpod.dev)
  [![GoRouter](https://img.shields.io/badge/GoRouter-18.1.5-0ea5e9?style=for-the-badge)](https://pub.dev/packages/go_router)

  🌐 **[Portafolio Web en GitHub Pages](https://jesuuusart.github.io/Practicas_DMI_220772/)** | 🏛️ **[Diagrama Interactivo en GitHub Pages](https://jesuuusart.github.io/Practicas_DMI_220772/Practica06/Docs/Architecture/cinemapedia_architecture.html)** | 📱 **[Probar Cinemapedia en Appetize.io](https://appetize.io/app/b_74eu6kqcxeaywnsltfglnnysce)**
</div>

---

## 1. 📖 Descripción del Proyecto

**Cinemapedia** es una aplicación móvil multiplataforma desarrollada en **Flutter** y **Dart** bajo **Clean Architecture** (`domain`, `infrastructure`, `presentation`, `config`), conectada a la API v3 de **The Movie Database (TMDB)** y complementada con **Doblaje Wiki** (`doblaje.fandom.com`) y **DubDB** (`dubdb.fandom.com`) para ofrecer reparto de doblaje real según el idioma activo.

### Características principales
- **Diseño cinematográfico oscuro:** paleta base Obsidian (`#0A0D14`) y Slate (`#131824` / `#1B2233`) con acento llamativo Carmesí (`#FF2E54`) y Dorado (`#FBBF24`) para calificaciones, además de la matrícula **`220772`** visible en Splash, AppBar, Drawer y Detalle.
- **Inicio animado y navegación fluida:** pantalla Splash inicial (`SplashScreen`) con animación de pulso que transiciona sola a `/home/0`, indicador `FullScreenLoader` mientras llegan las listas, `RefreshIndicator` (pull-to-refresh) y botón flotante animado para regresar arriba.
- **Carrusel de estrenos interactivo:** autoplay automático, flechas laterales de avance/retroceso, indicadores tipo píldora y título + sinopsis corta legibles sobre degradado oscuro.
- **Listas infinitas y cuadrícula Masonry:** listas horizontales (*En cines*, *Próximamente*, *Mejor calificadas* / *En emisión*, *Al aire hoy*) y vista *Populares* en `MasonryGridView` con paginación infinita al deslizar.
- **Detalle completo de Películas y Series:** póster, título, sinopsis, fecha de estreno/primera emisión, **clasificación por edad del país del idioma** (`B · MX`, `B15 · MX`, `PG-13 · US`, `FSK 12 · DE`, o `NR`), géneros, **Reparto original**, **Reparto de doblaje** en el idioma seleccionado, **tráiler de YouTube integrado** (`youtube_player_flutter`) y **títulos similares** navegables.
- **Búsqueda en tiempo real y Favoritos persistentes:** búsqueda debounced con resultados al instante y favoritos guardados localmente en `SharedPreferences` de forma independiente para Películas y Series.
- **Menú lateral (Drawer) y 6 Idiomas:** cambio dinámico de **Contenido** (*Películas* / *Series*) e **Idioma** (*Español*, *English*, *Français*, *Deutsch*, *中文*, *العربية*) persistido entre reinicios, con respaldo automático de sinopsis/tráiler en inglés (`en-US`) y dirección de pantalla **LTR fija** cuando se elige árabe.
- **Icono adaptativo centrado:** diseñado para verse completo y centrado en cualquier máscara Android (círculo, cuadrado, squircle).

---

## 2. 🏛️ Diagrama de Arquitectura Interactivo (Archify)

> 🌐 **Abrir visor interactivo en GitHub Pages:**  
> [**Arquitectura de Cinemapedia — Visor Interactivo Archify ↗**](https://jesuuusart.github.io/Practicas_DMI_220772/Practica06/Docs/Architecture/cinemapedia_architecture.html)

<div align="center">
  <a href="https://jesuuusart.github.io/Practicas_DMI_220772/Practica06/Docs/Architecture/cinemapedia_architecture.html" title="Haz clic para abrir el diagrama interactivo de Cinemapedia en GitHub Pages">
    <img src="Docs/Architecture/cinemapedia_architecture.visual-check.2048x1320.dark.png" alt="Arquitectura de Cinemapedia (Modo Oscuro)" width="49%" />
    <img src="Docs/Architecture/cinemapedia_architecture.visual-check.2048x1320.light.png" alt="Arquitectura de Cinemapedia (Modo Claro)" width="49%" />
  </a>
  <p><em>👆 Haz clic en cualquiera de las dos imágenes para abrir el diagrama interactivo completo en GitHub Pages</em></p>
</div>

Archivos del diagrama en [`Docs/Architecture/`](Docs/Architecture/):
- 🌐 [Visor interactivo HTML (`cinemapedia_architecture.html`)](Docs/Architecture/cinemapedia_architecture.html)
- 🧩 [Especificación Archify JSON (`cinemapedia.architecture.json`)](Docs/Architecture/cinemapedia.architecture.json)
- 🖼️ Previsualizaciones estáticas: [Modo Oscuro](Docs/Architecture/cinemapedia_architecture.visual-check.2048x1320.dark.png) | [Modo Claro](Docs/Architecture/cinemapedia_architecture.visual-check.2048x1320.light.png)

---

## 3. 📋 Matriz de Cumplimiento (Rúbrica 100 Firmas + Extras)

| No. | Requerimiento | Estatus | Implementación en el proyecto |
|:---:|:---|:---:|:---|
| **1** | **Pantalla de carga (Splash)** | 🟢 Concluida | Animación de inicio con pulso y matrícula `220772` que navega sola a `/home/0` en [`splash_screen.dart`](cinemapedia/lib/presentation/screens/splash/splash_screen.dart). |
| **2** | **Carga inicial** | 🟢 Concluida | `FullScreenLoader` animado mientras cargan las listas iniciales en [`full_screen_loader.dart`](cinemapedia/lib/presentation/widgets/shared/full_screen_loader.dart). |
| **3** | **Carrusel de estrenos** | 🟢 Concluida | Autoplay, flechas laterales avanzar/retroceder e indicadores tipo píldora en [`movies_slideshow.dart`](cinemapedia/lib/presentation/widgets/movies/movies_slideshow.dart). |
| **4** | **Título y descripción en carrusel** | 🟢 Concluida | Título y sinopsis corta legibles sobre degradado oscuro en cada diapositiva. |
| **5** | **Listas horizontales infinitas** | 🟢 Concluida | *En cines*, *Próximamente* y *Mejor calificadas* con paginación infinita en [`movie_horizontal_listview.dart`](cinemapedia/lib/presentation/widgets/movies/movie_horizontal_listview.dart). |
| **6** | **Barra inferior** | 🟢 Concluida | *Inicio*, *Populares* y *Favoritos* con indicador carmesí activo en [`custom_bottom_navigation.dart`](cinemapedia/lib/presentation/widgets/shared/custom_bottom_navigation.dart). |
| **7** | **Populares (Masonry)** | 🟢 Concluida | Cuadrícula escalonada infinita en [`popular_view.dart`](cinemapedia/lib/presentation/views/movies/popular_view.dart) y [`movie_masonry.dart`](cinemapedia/lib/presentation/widgets/movies/movie_masonry.dart). |
| **8** | **Detalle de película** | 🟢 Concluida | Póster, título, sinopsis, géneros y fecha de estreno en [`movie_screen.dart`](cinemapedia/lib/presentation/screens/movies/movie_screen.dart). |
| **9** | **Reparto y tráiler** | 🟢 Concluida | Actores en [`actors_by_movie.dart`](cinemapedia/lib/presentation/widgets/actors/actors_by_movie.dart) y reproductor YouTube en [`videos_from_movie.dart`](cinemapedia/lib/presentation/widgets/videos/videos_from_movie.dart). |
| **10** | **Películas similares** | 🟢 Concluida | Carrusel al final del detalle que abre su propio detalle en [`similar_movies.dart`](cinemapedia/lib/presentation/widgets/movies/similar_movies.dart). |
| **11** | **Clasificación de edad** | 🟢 Concluida | Etiqueta según país del idioma (`B · MX`, `PG-13 · US`, `FSK 12 · DE`) y `NR` cuando no hay dato en [`moviedb_datasource.dart`](cinemapedia/lib/infrastructure/datasources/moviedb_datasource.dart). |
| **12** | **Búsqueda en tiempo real** | 🟢 Concluida | Sugerencias debounced al escribir y navegación al detalle en [`search_movie_delegate.dart`](cinemapedia/lib/presentation/delegates/search_movie_delegate.dart). |
| **13** | **Favoritos + estado vacío** | 🟢 Concluida | Corazón reactivo, actualización en [`favorites_view.dart`](cinemapedia/lib/presentation/views/movies/favorites_view.dart) y mensaje vacío con botón para buscar. |
| **14** | **Favoritos guardados** | 🟢 Concluida | Persistencia local en [`shared_preferences_local_storage_datasource.dart`](cinemapedia/lib/infrastructure/datasources/shared_preferences_local_storage_datasource.dart). |
| **15** | **Menú lateral y Configuración** | 🟢 Concluida | `AppDrawer` accesible desde barra o gesto lateral con *Contenido* e *Idioma* en [`app_drawer.dart`](cinemapedia/lib/presentation/widgets/shared/app_drawer.dart). |
| **16** | **Cambio de idioma** | 🟢 Concluida | Español, English, Français, Deutsch, 中文 y العربية en [`app_localizations.dart`](cinemapedia/lib/config/l10n/app_localizations.dart). |
| **17** | **Idioma recordado** | 🟢 Concluida | Persistencia de idioma y tipo de contenido en [`settings_provider.dart`](cinemapedia/lib/presentation/providers/settings/settings_provider.dart). |
| **18** | **Respaldo en inglés y árabe LTR** | 🟢 Concluida | Sinopsis/tráiler de respaldo en `en-US` y `Directionality(textDirection: TextDirection.ltr)` en [`main.dart`](cinemapedia/lib/main.dart). |
| **19** | **Películas y Series** | 🟢 Concluida | Cambio global a Series en Inicio, Populares, Favoritos, Búsqueda y Detalle (reparto, similares y clasificación). |
| **20** | **Icono adaptativo y APK** | 🟢 Concluida | Icono adaptativo generado en [`assets/icons/`](cinemapedia/assets/icons/) (`ic_launcher.xml`), APK compilado y publicación en [Appetize.io](https://appetize.io/app/b_74eu6kqcxeaywnsltfglnnysce). |
| **Extra** | **Doblajes por idioma** | 🟢 Concluida | Reparto de doblaje real (Doblaje Wiki + DubDB + fotos TMDB) en [`dubbing_datasource.dart`](cinemapedia/lib/infrastructure/datasources/dubbing_datasource.dart) y [`dubbing_actors_by_movie.dart`](cinemapedia/lib/presentation/widgets/actors/dubbing_actors_by_movie.dart). |
| **Extra** | **Matrícula `220772`** | 🟢 Concluida | Visible en Splash, AppBar, Drawer y pie de Detalle. |

---

## 4. 📸 Evidencias de Ejecución

Todas las capturas reales obtenidas en el emulador Android se encuentran en [`evidencias/`](evidencias/):

### 4.1 Inicio, Icono y Navegación
| Splash animado (`220772`) | Icono en Launcher | Apertura Android | Carga inicial | Inicio (Películas) | Populares Masonry (Francés) |
|:---:|:---:|:---:|:---:|:---:|:---:|
| <img src="evidencias/01_splash_screen.png" width="150" /> | <img src="evidencias/02_icono_launcher.png" width="150" /> | <img src="evidencias/03_icono_apertura_android.png" width="150" /> | <img src="evidencias/04_carga_inicial.png" width="150" /> | <img src="evidencias/05_inicio_peliculas_espanol.png" width="150" /> | <img src="evidencias/06_populares_masonry_frances.png" width="150" /> |

### 4.2 Detalle, Reparto, Doblaje, Tráiler y Similares
| Detalle y Clasificación (`B · MX`) | Reparto original + Doblaje (`ES`) | Tráiler YouTube + Similares |
|:---:|:---:|:---:|
| <img src="evidencias/07_detalle_pelicula_clasificacion.png" width="190" /> | <img src="evidencias/08_reparto_original_y_doblaje.png" width="190" /> | <img src="evidencias/09_trailer_youtube_y_similares.png" width="190" /> |

### 4.3 Búsqueda en Tiempo Real y Favoritos
| Búsqueda en tiempo real | Favoritos vacío | Favoritos guardados (`3`) |
|:---:|:---:|:---:|
| <img src="evidencias/10_busqueda_tiempo_real.png" width="190" /> | <img src="evidencias/11_favoritos_peliculas_vacio.png" width="190" /> | <img src="evidencias/12_favoritos_peliculas_guardadas.png" width="190" /> |

### 4.4 Menú Lateral, Idiomas (ES / DE / AR LTR) y Modo Series
| Drawer en Español (`220772`) | Drawer en Alemán (`DE`) | Árabe sin volteo (`LTR`) | Cambio a Series |
|:---:|:---:|:---:|:---:|
| <img src="evidencias/13_drawer_configuracion_espanol.png" width="170" /> | <img src="evidencias/14_drawer_idioma_aleman.png" width="170" /> | <img src="evidencias/15_drawer_idioma_arabe_ltr.png" width="170" /> | <img src="evidencias/16_drawer_contenido_series.png" width="170" /> |

| Inicio (Modo Series) | Detalle de Serie | Favoritos Series vacío | Favoritos Series guardadas (`2`) |
|:---:|:---:|:---:|:---:|
| <img src="evidencias/17_inicio_series.png" width="170" /> | <img src="evidencias/18_detalle_serie_clasificacion.png" width="170" /> | <img src="evidencias/19_favoritos_series_vacio.png" width="170" /> | <img src="evidencias/20_favoritos_series_guardadas.png" width="170" /> |

---

## 5. 📱 Demo en Vivo en Appetize.io

La aplicación compilada en APK release se encuentra publicada y lista para probarse desde el navegador en **Appetize.io**:

- 🔗 [**Probar Cinemapedia en Vivo en Appetize.io ↗**](https://appetize.io/app/b_74eu6kqcxeaywnsltfglnnysce)

---

## 6. ⚙️ Estructura del Proyecto y Ejecución

```text
Practica06/
├── Docs/
│   └── Architecture/
│       ├── cinemapedia.architecture.json
│       ├── cinemapedia_architecture.html
│       ├── cinemapedia_architecture.visual-check.2048x1320.dark.png
│       └── cinemapedia_architecture.visual-check.2048x1320.light.png
├── evidencias/
│   ├── 01_splash_screen.png
│   ├── ...
│   └── 20_favoritos_series_guardadas.png
├── cinemapedia/
│   ├── assets/
│   │   ├── icons/
│   │   └── loaders/
│   ├── lib/
│   │   ├── config/          # Constantes, idiomas, l10n, router, tema, helpers
│   │   ├── domain/          # Entidades, contratos de datasources y repositorios
│   │   ├── infrastructure/  # Modelos TMDB, mappers, datasources (TMDB/Doblaje/Storage)
│   │   └── presentation/    # Providers Riverpod, pantallas, vistas, delegates y widgets
│   └── test/                # Pruebas unitarias y de widgets
└── README.md
```

### Cómo ejecutar localmente
1. Crea o verifica el archivo `Practica06/cinemapedia/.env` con tu API Key v3 de TMDB:
   ```env
   THE_MOVIEDB_KEY=tu_api_key_de_tmdb
   ```
2. Instala dependencias y verifica pruebas:
   ```powershell
   cd Practica06\cinemapedia
   flutter pub get
   flutter analyze
   flutter test
   ```
3. Ejecuta en el emulador o dispositivo conectado:
   ```powershell
   flutter run
   ```
