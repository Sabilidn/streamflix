class User {
  final String id;
  final String username;
  final String email;
  final String profilePicture;
  final String subscription;
  final List<String> watchlist;
  final List<ContinueWatching> continueWatching;
  final Preferences preferences;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.profilePicture,
    required this.subscription,
    required this.watchlist,
    required this.continueWatching,
    required this.preferences,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      profilePicture: json['profilePicture'] ?? '',
      subscription: json['subscription'] ?? 'free',
      watchlist: List<String>.from(json['watchlist'] ?? []),
      continueWatching: List<ContinueWatching>.from(
        (json['continueWatching'] ?? []).map((x) => ContinueWatching.fromJson(x)),
      ),
      preferences: Preferences.fromJson(json['preferences'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'profilePicture': profilePicture,
      'subscription': subscription,
      'watchlist': watchlist,
      'continueWatching': continueWatching.map((x) => x.toJson()).toList(),
      'preferences': preferences.toJson(),
    };
  }
}

class ContinueWatching {
  final String contentId;
  final int currentTime;
  final DateTime lastWatched;

  ContinueWatching({
    required this.contentId,
    required this.currentTime,
    required this.lastWatched,
  });

  factory ContinueWatching.fromJson(Map<String, dynamic> json) {
    return ContinueWatching(
      contentId: json['contentId'] ?? '',
      currentTime: json['currentTime'] ?? 0,
      lastWatched: DateTime.parse(json['lastWatched'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'contentId': contentId,
      'currentTime': currentTime,
      'lastWatched': lastWatched.toIso8601String(),
    };
  }
}

class Preferences {
  final List<String> genres;
  final List<String> languages;

  Preferences({
    required this.genres,
    required this.languages,
  });

  factory Preferences.fromJson(Map<String, dynamic> json) {
    return Preferences(
      genres: List<String>.from(json['genres'] ?? []),
      languages: List<String>.from(json['languages'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'genres': genres,
      'languages': languages,
    };
  }
}
