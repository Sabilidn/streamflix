import 'package:equatable/equatable.dart';
import 'package:streamflix/models/content_model.dart';

abstract class ContentState extends Equatable {
  const ContentState();

  @override
  List<Object> get props => [];
}

class ContentInitial extends ContentState {}

class ContentLoading extends ContentState {}

class ContentLoaded extends ContentState {
  final List<Content> featuredContent;
  final List<Content> trendingContent;
  final List<Content> movies;
  final List<Content> series;
  final List<Content> continueWatching;

  const ContentLoaded({
    required this.featuredContent,
    required this.trendingContent,
    required this.movies,
    required this.series,
    required this.continueWatching,
  });

  @override
  List<Object> get props => [
    featuredContent,
    trendingContent,
    movies,
    series,
    continueWatching,
  ];
}

class ContentError extends ContentState {
  final String message;

  const ContentError(this.message);

  @override
  List<Object> get props => [message];
}
