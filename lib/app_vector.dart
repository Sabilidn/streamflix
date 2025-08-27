// app_vector.dart
// Vector assets and icon constants for StreamFlix application

class AppVectors {
  // Logo and branding vectors
  static const String logo = 'assets/icons/logo.svg';
  static const String logoWhite = 'assets/icons/logo_white.svg';
  static const String logoCompact = 'assets/icons/logo_compact.svg';

  // Navigation icons
  static const String home = 'assets/icons/home.svg';
  static const String search = 'assets/icons/search.svg';
  static const String library = 'assets/icons/library.svg';
  static const String profile = 'assets/icons/profile.svg';

  // Content interaction icons
  static const String play = 'assets/icons/play.svg';
  static const String pause = 'assets/icons/pause.svg';
  static const String volume = 'assets/icons/volume.svg';
  static const String fullscreen = 'assets/icons/fullscreen.svg';
  static const String exitFullscreen = 'assets/icons/exit_fullscreen.svg';
  static const String subtitles = 'assets/icons/subtitles.svg';
  static const String quality = 'assets/icons/quality.svg';
  static const String speed = 'assets/icons/speed.svg';

  // Content actions
  static const String addToList = 'assets/icons/add_to_list.svg';
  static const String like = 'assets/icons/like.svg';
  static const String dislike = 'assets/icons/dislike.svg';
  static const String share = 'assets/icons/share.svg';
  static const String download = 'assets/icons/download.svg';

  // User interface icons
  static const String menu = 'assets/icons/menu.svg';
  static const String close = 'assets/icons/close.svg';
  static const String back = 'assets/icons/back.svg';
  static const String forward = 'assets/icons/forward.svg';
  static const String settings = 'assets/icons/settings.svg';
  static const String notification = 'assets/icons/notification.svg';

  // Content type indicators
  static const String movie = 'assets/icons/movie.svg';
  static const String series = 'assets/icons/series.svg';
  static const String episode = 'assets/icons/episode.svg';
  static const String trending = 'assets/icons/trending.svg';
  static const String featured = 'assets/icons/featured.svg';
  static const String newRelease = 'assets/icons/new_release.svg';

  // Rating and quality badges
  static const String hd = 'assets/icons/hd.svg';
  static const String uhd = 'assets/icons/uhd.svg';
  static const String dolby = 'assets/icons/dolby.svg';
  static const String imdb = 'assets/icons/imdb.svg';
  static const String rating = 'assets/icons/rating.svg';

  // Authentication icons
  static const String email = 'assets/icons/email.svg';
  static const String password = 'assets/icons/password.svg';
  static const String google = 'assets/icons/google.svg';
  static const String facebook = 'assets/icons/facebook.svg';
  static const String apple = 'assets/icons/apple.svg';

  // Utility functions for vector assets
  static String getGenreIcon(String genre) {
    final genreIcons = {
      'action': 'assets/icons/genre_action.svg',
      'adventure': 'assets/icons/genre_adventure.svg',
      'comedy': 'assets/icons/genre_comedy.svg',
      'drama': 'assets/icons/genre_drama.svg',
      'fantasy': 'assets/icons/genre_fantasy.svg',
      'horror': 'assets/icons/genre_horror.svg',
      'romance': 'assets/icons/genre_romance.svg',
      'sci-fi': 'assets/icons/genre_sci_fi.svg',
      'thriller': 'assets/icons/genre_thriller.svg',
      'documentary': 'assets/icons/genre_documentary.svg',
      'animation': 'assets/icons/genre_animation.svg',
      'crime': 'assets/icons/genre_crime.svg',
      'family': 'assets/icons/genre_family.svg',
      'history': 'assets/icons/genre_history.svg',
      'music': 'assets/icons/genre_music.svg',
      'mystery': 'assets/icons/genre_mystery.svg',
      'sport': 'assets/icons/genre_sport.svg',
      'war': 'assets/icons/genre_war.svg',
      'western': 'assets/icons/genre_western.svg',
    };
    return genreIcons[genre.toLowerCase()] ?? 'assets/icons/genre_default.svg';
  }

  static String getContentTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'movie':
        return movie;
      case 'series':
        return series;
      case 'episode':
        return episode;
      default:
        return movie;
    }
  }

  static String getQualityIcon(String quality) {
    switch (quality.toLowerCase()) {
      case '4k':
      case 'uhd':
        return uhd;
      case 'hd':
        return hd;
      case 'dolby':
      case 'dolby atmos':
        return dolby;
      default:
        return hd;
    }
  }
}
