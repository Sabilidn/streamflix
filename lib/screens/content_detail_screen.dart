// screens/content_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:streamflix/cubits/content/content_cubit.dart';
import 'package:streamflix/models/content_model.dart';
import 'package:streamflix/navigation/app_navigation.dart';
import 'package:streamflix/theme/app_theme.dart';
import 'package:streamflix/widgets/content_card.dart';

class ContentDetailScreen extends StatefulWidget {
  final String contentId;

  const ContentDetailScreen({super.key, required this.contentId});

  @override
  State<ContentDetailScreen> createState() => _ContentDetailScreenState();
}

class _ContentDetailScreenState extends State<ContentDetailScreen> {
  Content? _content;
  List<Content> _similarContent = [];

  @override
  void initState() {
    super.initState();
    _loadContent();
  }

  void _loadContent() {
    final contentCubit = context.read<ContentCubit>();
    final state = contentCubit.state;
    
    if (state is ContentLoaded) {
      // Find the content by ID
      final allContent = [
        ...?state.featuredContent,
        ...?state.trendingContent,
        ...?state.movies,
        ...?state.series,
        ...?state.continueWatching,
      ];
      
      _content = allContent.firstWhere(
        (content) => content.id == widget.contentId,
        orElse: () => Content(
          id: '',
          title: 'Content Not Found',
          description: '',
          type: 'movie',
          genres: [],
          releaseYear: 0,
          duration: '',
          rating: '',
          posterUrl: '',
          thumbnailUrl: '',
          videoUrl: '',
          trailerUrl: '',
          quality: [],
          languages: [],
          imdbRating: 0,
          seasons: [],
          isFeatured: false,
          isTrending: false,
          viewCount: 0,
          cast: [],
          director: [],
          tags: [],
        ),
      );

      // Get similar content (same genre)
      if (_content != null && _content!.genres.isNotEmpty) {
        _similarContent = allContent
            .where((content) =>
                content.id != _content!.id &&
                content.genres.any((genre) => _content!.genres.contains(genre)))
            .take(10)
            .toList();
      }
    }
  }

  void _playContent() {
    if (_content != null) {
      AppNavigation.navigateTo(
        AppNavigation.watch,
        arguments: {'content': _content},
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_content == null) {
      return Scaffold(
        backgroundColor: AppTheme.backgroundColor,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: CustomScrollView(
        slivers: [
          // App Bar with backdrop
          SliverAppBar(
            expandedHeight: 300,
            backgroundColor: Colors.transparent,
            elevation: 0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: _content!.thumbnailUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Colors.grey[800],
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey[800],
                      child: const Icon(Icons.error, color: Colors.white),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppTheme.backgroundColor.withOpacity(0.7),
                          AppTheme.backgroundColor,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          // Content Details
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Basic Info
                  Text(
                    _content!.title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  // Metadata Row
                  Row(
                    children: [
                      Text(
                        '${_content!.releaseYear}',
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _content!.rating,
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _content!.duration,
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(Icons.hd, color: Colors.grey, size: 16),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Genres
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: _content!.genres
                        .map((genre) => Chip(
                              label: Text(
                                genre,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                              backgroundColor: Colors.grey[800],
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 16),

                  // Play Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _playContent,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.play_arrow, size: 24),
                          SizedBox(width: 8),
                          Text(
                            'Play',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Description
                  Text(
                    _content!.description,
                    style: TextStyle(
                      color: Colors.grey[300],
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Cast
                  if (_content!.cast.isNotEmpty) ...[
                    const Text(
                      'Cast',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _content!.cast.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 16),
                            child: Text(
                              _content!.cast[index],
                              style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 14,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Similar Content
                  if (_similarContent.isNotEmpty) ...[
                    const Text(
                      'More Like This',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 180,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _similarContent.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: ContentCard(content: _similarContent[index]),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
