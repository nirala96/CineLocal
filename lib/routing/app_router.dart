import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/home/home_screen.dart';
import '../features/details/movie_details_screen.dart';
import '../features/saved/saved_screen.dart';
import '../features/search/search_screen.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
    GoRoute(path: '/saved', builder: (_, __) => const SavedScreen()),
    GoRoute(path: '/search', builder: (_, __) => const SearchScreen()),
    GoRoute(path: '/movie/:id', builder: (_, s) {
      final id = int.parse(s.pathParameters['id']!);
      return MovieDetailsScreen(movieId: id);
    }),
  ],
);
