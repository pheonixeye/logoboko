import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logoboko/pages/login_page/login_page.dart';
import 'package:logoboko/pages/login_page/pages/dashboard_page/dashboard_page.dart';
import 'package:logoboko/pages/not_found_404/not_found_404.dart';

class AppRouter {
  static const loginPage = '/';
  static const notFound404 = '404';
  static const dashboard = 'app';

  static final GoRouter router = GoRouter(
    initialLocation: loginPage,
    debugLogDiagnostics: true,
    errorPageBuilder: (context, state) {
      return MaterialPage(
        key: state.pageKey,
        child: NotFound404Page(
          key: state.pageKey,
        ),
      );
    },
    routes: [
      GoRoute(
        path: loginPage,
        name: loginPage,
        builder: (context, state) {
          return LoginPage(
            key: state.pageKey,
          );
        },
        routes: [
          GoRoute(
            path: dashboard,
            name: dashboard,
            builder: (context, state) {
              return DashboardPage(
                key: state.pageKey,
              );
            },
          ),
        ],
      ),
    ],
  );
}
