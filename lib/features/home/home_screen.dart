import 'dart:io';

import 'package:arunproject/core/env/app_config.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/movie.dart';
import '../../data/repo/movie_repository.dart';
import '../widgets/movie_grid.dart';
import 'package:go_router/go_router.dart';
import '../../main.dart';

final trendingProvider = StreamProvider.autoDispose<List<Movie>>((ref) {
  final repo = ref.read(repoProvider);
  // Trigger a refresh but show cached immediately
  repo.refreshTrending();
  return repo.watchTrending();
});
final nowPlayingProvider = StreamProvider.autoDispose<List<Movie>>((ref) {
  final repo = ref.read(repoProvider);
  repo.refreshNowPlaying();
  return repo.watchNowPlaying();
});

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trending = ref.watch(trendingProvider);
    final nowPlaying = ref.watch(nowPlayingProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies'),
        actions: [
          IconButton(
              onPressed: () => context.push('/search'),
              icon: const Icon(Icons.search)),
          IconButton(
              onPressed: () => context.push('/saved'),
              icon: const Icon(Icons.bookmark)),
        ],
      ),
      body: Column(
        children: [
          OfflineBanner(),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                final connectivity = await Connectivity().checkConnectivity();
                if (connectivity == ConnectivityResult.none) {
                  // show popup (SnackBar)
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("You are currently offline")),
                    );
                  }
                  return;
                }
                final repo = ref.read(repoProvider);
                await Future.wait([
                  repo.refreshTrending(),
                  repo.refreshNowPlaying(),
                ]);
              },
              child: ListView(
                children: [
                  trending.when(
                    data: (movies) =>
                        _Section(title: 'Trending', items: movies),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Center(child: Text('Error: $e')),
                  ),
                  nowPlaying.when(
                    data: (movies) =>
                        _Section(title: 'Now Playing', items: movies),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Center(child: Text('Error: $e')),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _build(AsyncValue<List<Movie>> state, BuildContext context) {
    return state.when(
      data: (items) => SizedBox(
          height: 280,
          child: MovieGrid(
              items: items, onTap: (m) => context.push('/movie/${m.id}'))),
      loading: () => const SizedBox(
          height: 280, child: Center(child: CircularProgressIndicator())),
      error: (e, _) =>
          SizedBox(height: 80, child: Center(child: Text('Error: $e'))),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<Movie> items;
  const _Section({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(title,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          height: 220,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) {
              final m = items[i];
              final localPoster = m.localPoster;
              final posterUrl = m.localPoster ??
      (m.posterPath == null ? null : '${AppConfig.imageBase}${m.posterPath}');
              return GestureDetector(
                onTap: () => context.push('/movie/${m.id}'),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: localPoster != null && File(localPoster).existsSync()
                      ? Image.file(
                          File(localPoster),
                          width: 140,
                          fit: BoxFit.cover,
                        )
                      : posterUrl == null
                          ? Container(
                              width: 140,
                              color: Colors.grey.shade800,
                              child:
                                  const Icon(Icons.movie, color: Colors.white),
                            )
                          : CachedNetworkImage(
                              imageUrl: posterUrl,
                              cacheKey: '${m.id}_poster',
                              width: 140,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator()),
                              errorWidget: (context, url, error) => const Icon(
                                  Icons.broken_image,
                                  color: Colors.grey),
                            ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ConnectivityResult>>(
      stream: Connectivity().onConnectivityChanged,
      builder: (_, snapshot) {
        final results = snapshot.data ?? [];
        final isOffline = results.contains(ConnectivityResult.none);

        if (isOffline) {
          return Container(
            color: Colors.redAccent,
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            child: const Text(
              "You're offline",
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
