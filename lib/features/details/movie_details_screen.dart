import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/env/app_config.dart';
import '../../data/models/movie.dart';
import '../../data/repo/movie_repository.dart';
import '../../main.dart';

final detailsProvider = FutureProvider.family<Movie, int>((ref, id) {
  return ref.read(repoProvider).getDetails(id);
});
final bookmarkStateProvider = FutureProvider.family<bool, int>((ref, id) async {
  final row =
      await (ref.read(repoProvider).db.select(ref.read(repoProvider).db.movies)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  return row?.isBookmarked ?? false;
});




class MovieDetailsScreen extends ConsumerWidget {
  final int movieId;
  const MovieDetailsScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final details = ref.watch(detailsProvider(movieId));
    final isBookmarked = ref.watch(bookmarkStateProvider(movieId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        actions: [
          IconButton(
            onPressed: () =>
                Share.share('movies://movie/$movieId'), // fake deep link
            icon: const Icon(Icons.share),
          ),
        ],
      ),
      floatingActionButton: isBookmarked.when(
        data: (b) => Padding(
          padding: const EdgeInsets.only(bottom: 65.0),
          child: FloatingActionButton.extended(
            onPressed: () => ref
                .read(repoProvider)
                .setBookmark(movieId, !b)
                .then((_) => ref.refresh(bookmarkStateProvider(movieId))),
            label: Text(b ? 'Bookmarked' : 'Bookmark'),
            icon: Icon(b ? Icons.bookmark : Icons.bookmark_border),
          ),
        ),
        loading: () => const SizedBox.shrink(),
        error: (_, __) => const SizedBox.shrink(),
      ),
      body: details.when(
        data: (m) => _Content(m),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  final Movie m;
  const _Content(this.m);

  @override
  Widget build(BuildContext context) {
    final poster = m.backdropPath ?? m.posterPath;
    final url = poster == null ? null : '${AppConfig.imageBase}$poster';
    return ListView(
      children: [
        if (url != null)
          Stack(
            alignment: Alignment.bottomLeft,
            children: [
              Expanded(
                child: CachedNetworkImage(
                  imageUrl: url,
                  cacheKey: '${m.id}_poster',
                  placeholder: (context, url) =>
                      Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                      Icon(Icons.broken_image, color: Colors.grey),
                ),
              ),
              Container(
                height: 250,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(m.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    )),
              )
            ],
          ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Play'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                ),
                const SizedBox(width: 12),
                // OutlinedButton.icon(
                //   onPressed: () {},
                //   icon: const Icon(Icons.bookmark_border),
                //   label: const Text('My List'),
                //   style: OutlinedButton.styleFrom(
                //     foregroundColor: Colors.white,
                //     side: const BorderSide(color: Colors.white),
                //   ),
                // )
              ]),
              const SizedBox(height: 16),
              Text(m.overview, style: const TextStyle(color: Colors.white70)),
            ],
          ),
        )
      ],
    );
  }
}


