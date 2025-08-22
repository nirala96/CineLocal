import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../core/env/app_config.dart';
import '../../data/models/movie.dart';

class MovieGrid extends StatelessWidget {
  final List<Movie> items;
  final void Function(Movie) onTap;
  const MovieGrid({super.key, required this.items, required this.onTap});

  @override
  Widget build(BuildContext context) {
  return GridView.builder(
    padding: const EdgeInsets.all(12),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 0.58, 
    ),
    itemCount: items.length,
    itemBuilder: (_, i) {
      final m = items[i];

      final localPoster = m.localPoster; 
      final posterUrl = m.localPoster ??
    (m.posterPath == null ? null : '${AppConfig.imageBase}${m.posterPath}');

      return InkWell(
        onTap: () => onTap(m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 2 / 3,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: localPoster != null && File(localPoster).existsSync()
                    ? Image.file(
                        File(localPoster),
                        fit: BoxFit.cover,
                      )
                    : posterUrl == null
                        ? Container(color: Colors.grey.shade300)
                        : CachedNetworkImage(
                            imageUrl: posterUrl,
                            cacheKey: '${m.id}_poster',
                            fit: BoxFit.cover,
                            placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator()),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.broken_image,
                                    color: Colors.grey),
                          ),
              ),
            ),
            const SizedBox(height: 6),
            Flexible(
              child: Text(
                m.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      );
    },
  );
}
}

