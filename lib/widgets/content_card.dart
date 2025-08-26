// widgets/content_card.dart
import 'package:flutter/material.dart';
import 'package:streamflix/models/content_model.dart';
import 'package:streamflix/navigation/app_navigation.dart';
import 'package:streamflix/theme/app_theme.dart';

class ContentCard extends StatelessWidget {
  final Content content;

  const ContentCard({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppNavigation.navigateTo(
          AppNavigation.contentDetail,
          arguments: {'contentId': content.id},
        );
      },
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Content thumbnail
            Container(
              width: 120,
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: AssetImage(content.thumbnailUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  // Play button overlay for videos
                  if (content.type == 'movie' || content.type == 'series')
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Icon(
                          Icons.play_arrow,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Content title
            Text(
              content.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            // Content rating and year
            Row(
              children: [
                // IMDB rating
                if (content.imdbRating > 0)
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: AppTheme.primaryColor,
                        size: 12,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        content.imdbRating.toString(),
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                if (content.imdbRating > 0) const SizedBox(width: 8),
                // Release year
                Text(
                  content.releaseYear.toString(),
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
