import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/splash/splash_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/shell/app_shell.dart';
import '../../features/home/home_screen.dart';
import '../../features/services/services_screen.dart';
import '../../features/portfolio/portfolio_screen.dart';
import '../../features/portfolio/project_details_screen.dart';
import '../../features/about/about_screen.dart';
import '../../features/contact/contact_screen.dart';
import '../../features/request_project/request_project_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/faq/faq_screen.dart';
import '../models/models.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const OnboardingScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            parentNavigatorKey: _shellNavigatorKey,
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/services',
            parentNavigatorKey: _shellNavigatorKey,
            builder: (context, state) => const ServicesScreen(),
          ),
          GoRoute(
            path: '/portfolio',
            parentNavigatorKey: _shellNavigatorKey,
            builder: (context, state) => const PortfolioScreen(),
          ),
          GoRoute(
            path: '/contact',
            parentNavigatorKey: _shellNavigatorKey,
            builder: (context, state) => const ContactScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/project-details',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final project = state.extra as ProjectItem;
          return ProjectDetailsScreen(project: project);
        },
      ),
      GoRoute(
        path: '/about',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AboutScreen(),
      ),
      GoRoute(
        path: '/request-project',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const RequestProjectScreen(),
      ),
      GoRoute(
        path: '/settings',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/faq',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const FaqScreen(),
      ),
    ],
  );
});
