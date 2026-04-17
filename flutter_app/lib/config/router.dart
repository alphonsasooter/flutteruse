import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/chat/chat_screen.dart';
import '../screens/splash/splash_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {

  final authState = ref.watch(authStateProvider);
  final isLoggedIn = authState.isAuthenticated;

  return GoRouter(
    initialLocation: '/splash',

    redirect: (context, state) {

      final isSplash = state.matchedLocation == '/splash';
      final isAuthRoute = state.matchedLocation.startsWith('/auth');

      if (isSplash) return null;

      if (!isLoggedIn && !isAuthRoute) {
        return '/auth/login';
      }

      if (isLoggedIn && isAuthRoute) {
        return '/home';
      }

      return null;
    },

    routes: [
      GoRoute(
        path: '/splash',
        builder: (_, __) => const SplashScreen(),
      ),

      GoRoute(
        path: '/auth/login',
        builder: (_, __) => const LoginScreen(),
      ),

      GoRoute(
        path: '/auth/register',
        builder: (_, __) => const RegisterScreen(),
      ),

      ShellRoute(
        builder: (context, state, child) => HomeScreen(child: child),
        routes: [
          GoRoute(
            path: '/home',
            builder: (_, __) => const FeedTab(),
          ),

          GoRoute(
            path: '/profile/:userId',
            builder: (_, state) =>
                ProfileScreen(userId: state.pathParameters['userId']!),
          ),

          GoRoute(
            path: '/chat/:roomId',
            builder: (_, state) =>
                ChatScreen(roomId: state.pathParameters['roomId']!),
          ),
        ],
      ),
    ],
  );
});