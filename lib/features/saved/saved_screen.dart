import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/movie.dart';
import '../../data/repo/movie_repository.dart';
import '../widgets/movie_grid.dart';
import '../../main.dart';
import 'package:go_router/go_router.dart';

final savedProvider = StreamProvider.autoDispose<List<Movie>>((ref) => ref.read(repoProvider).watchBookmarks());

class SavedScreen extends ConsumerWidget {
  const SavedScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(savedProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: saved.when(
        data: (items) => items.isEmpty
            ? const Center(child: Text('No bookmarks yet'))
            : MovieGrid(items: items, onTap: (m) => context.push('/movie/${m.id}')),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
