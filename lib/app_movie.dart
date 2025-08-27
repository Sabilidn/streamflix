// app_movie.dart
// Movie-related constants, utilities, and data for StreamFlix application

class AppMovies {
  // Movie content types
  static const String typeMovie = 'movie';
  static const String typeSeries = 'series';
  static const String typeEpisode = 'episode';

  // Content ratings (MPAA and TV ratings)
  static const String ratingG = 'G';
  static const String ratingPG = 'PG';
  static const String ratingPG13 = 'PG-13';
  static const String ratingR = 'R';
  static const String ratingNC17 = 'NC-17';
  static const String ratingTVY = 'TV-Y';
  static const String ratingTVY7 = 'TV-Y7';
  static const String ratingTVG = 'TV-G';
  static const String ratingTVPG = 'TV-PG';
  static const String ratingTV14 = 'TV-14';
  static const String ratingTVMA = 'TV-MA';

  // Content genres
  static const List<String> genres = [
    'Action',
    'Adventure',
    'Animation',
    'Comedy',
    'Crime',
    'Documentary',
    'Drama',
    'Family',
    'Fantasy',
    'History',
    'Horror',
    'Music',
    'Mystery',
    'Romance',
    'Science Fiction',
    'TV Movie',
    'Thriller',
    'War',
    'Western',
  ];

  // Video quality options
  static const List<String> videoQualities = [
    'SD',
    'HD',
    'Full HD',
    '2K',
    '4K',
    '8K',
  ];

  // Audio quality options
  static const List<String> audioQualities = [
    'Stereo',
    'Dolby Digital',
    'Dolby Digital Plus',
    'Dolby Atmos',
    'DTS',
    'DTS:X',
  ];

  // Supported languages
  static const List<String> supportedLanguages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Italian',
    'Portuguese',
    'Russian',
    'Japanese',
    'Korean',
    'Chinese',
    'Hindi',
    'Arabic',
  ];

  // Content categories/sections
  static const List<String> contentSections = [
    'Featured',
    'Trending Now',
    'Popular Movies',
    'Top Series',
    'Continue Watching',
    'My List',
    'New Releases',
    'Top Rated',
    'Action & Adventure',
    'Comedy',
    'Drama',
    'Horror',
    'Documentaries',
    'Kids & Family',
  ];

  // Playback speeds
  static const List<double> playbackSpeeds = [
    0.25,
    0.5,
    0.75,
    1.0,
    1.25,
    1.5,
    1.75,
    2.0,
  ];

  // Utility functions
  static String getRatingDescription(String rating) {
    switch (rating) {
      case ratingG:
        return 'General Audiences - All ages admitted';
      case ratingPG:
        return 'Parental Guidance Suggested - Some material may not be suitable for children';
      case ratingPG13:
        return 'Parents Strongly Cautioned - Some material may be inappropriate for children under 13';
      case ratingR:
        return 'Restricted - Under 17 requires accompanying parent or adult guardian';
      case ratingNC17:
        return 'Adults Only - No one 17 and under admitted';
      case ratingTVY:
        return 'All Children - Appropriate for all children';
      case ratingTVY7:
        return 'Directed to Older Children - Appropriate for children age 7 and above';
      case ratingTVG:
        return 'General Audience - Appropriate for all ages';
      case ratingTVPG:
        return 'Parental Guidance Suggested - May contain material unsuitable for young children';
      case ratingTV14:
        return 'Parents Strongly Cautioned - May be unsuitable for children under 14';
      case ratingTVMA:
        return 'Mature Audience Only - Specifically designed to be viewed by adults';
      default:
        return 'Rating information not available';
    }
  }

  static bool isRatingSuitableForChildren(String rating) {
    final childSafeRatings = [ratingG, ratingPG, ratingTVY, ratingTVY7, ratingTVG];
    return childSafeRatings.contains(rating);
  }

  static String formatDuration(String duration) {
    // Convert duration string like "1h 30m" to minutes or vice versa
    if (duration.contains('h') && duration.contains('m')) {
      final parts = duration.split(' ');
      final hours = int.parse(parts[0].replaceAll('h', ''));
      final minutes = int.parse(parts[1].replaceAll('m', ''));
      return '${hours * 60 + minutes} minutes';
    } else if (duration.contains('m')) {
      final minutes = int.parse(duration.replaceAll('m', ''));
      if (minutes >= 60) {
        final hours = minutes ~/ 60;
        final remainingMinutes = minutes % 60;
        return '${hours}h ${remainingMinutes}m';
      }
      return duration;
    }
    return duration;
  }

  static String getGenreColor(String genre) {
    // Return a color associated with each genre (for UI theming)
    final genreColors = {
      'Action': '#FF6B6B',
      'Adventure': '#4ECDC4',
      'Animation': '#45B7D1',
      'Comedy': '#F9A826',
      'Crime': '#6C5CE7',
      'Documentary': '#00B894',
      'Drama': '#FD79A8',
      'Family': '#FDCB6E',
      'Fantasy': '#A29BFE',
      'History': '#E17055',
      'Horror': '#D63031',
      'Music': '#00CEC9',
      'Mystery': '#636E72',
      'Romance': '#E84393',
      'Science Fiction': '#0984E3',
      'Thriller': '#2D3436',
      'War': '#B2BEC3',
      'Western': '#F39C12',
    };
    return genreColors[genre] ?? '#6C5CE7'; // Default purple
  }

  static List<String> getSimilarGenres(String genre) {
    // Return genres that are similar to the given genre
    final genreGroups = {
      'Action': ['Adventure', 'Thriller', 'Crime'],
      'Adventure': ['Action', 'Fantasy', 'Science Fiction'],
      'Comedy': ['Romance', 'Family', 'Animation'],
      'Drama': ['Romance', 'Thriller', 'Crime'],
      'Fantasy': ['Adventure', 'Science Fiction', 'Animation'],
      'Horror': ['Thriller', 'Mystery', 'Crime'],
      'Romance': ['Comedy', 'Drama', 'Family'],
      'Science Fiction': ['Fantasy', 'Action', 'Adventure'],
      'Thriller': ['Horror', 'Crime', 'Mystery'],
    };
    return genreGroups[genre] ?? ['Action', 'Adventure', 'Drama'];
  }

  static String getContentTypeDisplayName(String type) {
    switch (type.toLowerCase()) {
      case 'movie':
        return 'Movie';
      case 'series':
        return 'TV Series';
      case 'episode':
        return 'Episode';
      default:
        return 'Content';
    }
  }

  // Content quality validation
  static bool isValidQuality(String quality) {
    return videoQualities.contains(quality) || 
           ['4K', 'HD', 'SD'].contains(quality.toUpperCase());
  }

  // Language validation
  static bool isValidLanguage(String language) {
    return supportedLanguages.contains(language);
  }

  // New utility functions
  static List<Content> getFeaturedContent(List<Content> allContent) {
    return allContent.where((content) => content.isFeatured).toList();
  }

  static List<Content> getTrendingContent(List<Content> allContent) {
    return allContent.where((content) => content.isTrending).toList();
  }

  static List<Content> getContentByGenre(List<Content> allContent, String genre) {
    return allContent.where((content) => content.genres.contains(genre)).toList();
  }

  static List<Content> getContentByRating(List<Content> allContent, String rating) {
    return allContent.where((content) => content.rating == rating).toList();
  }

  static List<Content> getContentByYear(List<Content> allContent, int year) {
    return allContent.where((content) => content.releaseYear == year).toList();
  }
}
