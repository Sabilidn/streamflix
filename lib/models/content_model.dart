class Content {
  final String id;
  final String title;
  final String description;
  final String type;
  final List<String> genres;
  final int releaseYear;
  final String duration;
  final String rating;
  final String posterUrl;
  final String thumbnailUrl;
  final String videoUrl;
  final String trailerUrl;
  final List<String> quality;
  final List<String> languages;
  final double imdbRating;
  final List<Season> seasons;
  final bool isFeatured;
  final bool isTrending;
  final int viewCount;
  final List<String> cast;
  final List<String> director;
  final List<String> tags;

  Content({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.genres,
    required this.releaseYear,
    required this.duration,
    required this.rating,
    required this.posterUrl,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.trailerUrl,
    required this.quality,
    required this.languages,
    required this.imdbRating,
    required this.seasons,
    required this.isFeatured,
    required this.isTrending,
    required this.viewCount,
    required this.cast,
    required this.director,
    required this.tags,
  });

  factory Content.fromJson(Map<String, dynamic> json) {
    return Content(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      type: json['type'] ?? '',
      genres: List<String>.from(json['genres'] ?? []),
      releaseYear: json['releaseYear'] ?? 0,
      duration: json['duration'] ?? '',
      rating: json['rating'] ?? '',
      posterUrl: json['posterUrl'] ?? '',
      thumbnailUrl: json['thumbnailUrl'] ?? '',
      videoUrl: json['videoUrl'] ?? '',
      trailerUrl: json['trailerUrl'] ?? '',
      quality: List<String>.from(json['quality'] ?? []),
      languages: List<String>.from(json['languages'] ?? []),
      imdbRating: (json['imdbRating'] ?? 0).toDouble(),
      seasons: List<Season>.from(
        (json['seasons'] ?? []).map((x) => Season.fromJson(x)),
      ),
      isFeatured: json['isFeatured'] ?? false,
      isTrending: json['isTrending'] ?? false,
      viewCount: json['viewCount'] ?? 0,
      cast: List<String>.from(json['cast'] ?? []),
      director: List<String>.from(json['director'] ?? []),
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type,
      'genres': genres,
      'releaseYear': releaseYear,
      'duration': duration,
      'rating': rating,
      'posterUrl': posterUrl,
      'thumbnailUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'trailerUrl': trailerUrl,
      'quality': quality,
      'languages': languages,
      'imdbRating': imdbRating,
      'seasons': seasons.map((x) => x.toJson()).toList(),
      'isFeatured': isFeatured,
      'isTrending': isTrending,
      'viewCount': viewCount,
      'cast': cast,
      'director': director,
      'tags': tags,
    };
  }
}

class Season {
  final int seasonNumber;
  final List<Episode> episodes;

  Season({
    required this.seasonNumber,
    required this.episodes,
  });

  factory Season.fromJson(Map<String, dynamic> json) {
    return Season(
      seasonNumber: json['seasonNumber'] ?? 0,
      episodes: List<Episode>.from(
        (json['episodes'] ?? []).map((x) => Episode.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'seasonNumber': seasonNumber,
      'episodes': episodes.map((x) => x.toJson()).toList(),
    };
  }
}

class Episode {
  final int episodeNumber;
  final String title;
  final String description;
  final String duration;
  final String videoUrl;
  final String thumbnail;

  Episode({
    required this.episodeNumber,
    required this.title,
    required this.description,
    required this.duration,
    required this.videoUrl,
    required this.thumbnail,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      episodeNumber: json['episodeNumber'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      duration: json['duration'] ?? '',
      videoUrl: json['videoUrl'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'episodeNumber': episodeNumber,
      'title': title,
      'description': description,
      'duration': duration,
      'videoUrl': videoUrl,
      'thumbnail': thumbnail,
    };
  }
}
