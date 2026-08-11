import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logoboko/pages/login_page/login_page.dart';
import 'package:logoboko/pages/login_page/pages/dashboard_page/dashboard_page.dart';
import 'package:logoboko/pages/login_page/pages/patient_directory_page/pages/new_patient_page/new_patient_page.dart';
import 'package:logoboko/pages/login_page/pages/patient_directory_page/patient_directory_page.dart';
import 'package:logoboko/pages/login_page/pages/procedure_logs_page/procedure_logs_page.dart';
import 'package:logoboko/pages/login_page/pages/procedures_and_categories_page/procedures_and_categories_page.dart';
import 'package:logoboko/pages/login_page/pages/profile_page/profile_page.dart';
import 'package:logoboko/pages/login_page/pages/signature_requests_page/signature_requests_page.dart';
import 'package:logoboko/pages/not_found_404/not_found_404.dart';
import 'package:logoboko/providers/px_auth.dart';
import 'package:logoboko/widgets/app_skeleton/app_skeleton.dart';

class AppRouter {
  AppRouter({required this.auth});

  static const loginPage = '/';
  static const notFound404 = '404';
  static const dashboard = 'app';
  static const patientDirectory = 'patient_directory';
  static const procedureLogs = 'procedure_logs';
  static const signatureRequests = 'signature_requests';
  static const proceduresAndCategories = 'procedures_and_categories';
  static const profile = 'profile';
  static const newPatient = 'new_patient';

  final PxAuth auth;

  late final GoRouter router = GoRouter(
    initialLocation: loginPage,
    refreshListenable: Listenable.merge([auth]),
    debugLogDiagnostics: true,
    errorPageBuilder: (context, state) {
      return MaterialPage(
        key: state.pageKey,
        child: NotFound404Page(
          key: state.pageKey,
        ),
      );
    },
    redirect: (context, state) async {
      final isLoggingIn = state.matchedLocation == loginPage;
      if (!auth.isLoggedIn && !isLoggingIn) {
        print('Router Redirect :-> auth.isLoggedIn : ${auth.isLoggedIn}');
        return loginPage;
      }
      if (auth.isLoggedIn && isLoggingIn) {
        print(
          //
          // ignore: leading_newlines_in_multiline_strings
          '''Router Redirect :-> auth.isLoggedIn : ${auth.isLoggedIn}
       :-> state.matchedLocation :-> ${state.matchedLocation}
       ''',
        );
        return '/$dashboard';
      }

      return null;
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
          StatefulShellRoute.indexedStack(
            builder: (context, state, navigationShell) {
              return AppSkeleton(
                key: state.pageKey,
                navigationShell: navigationShell,
              );
            },
            branches: [
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: profile,
                    name: profile,
                    builder: (context, state) {
                      return ProfilePage(
                        key: state.pageKey,
                      );
                    },
                  ),
                  GoRoute(
                    path: dashboard,
                    name: dashboard,
                    builder: (context, state) {
                      return DashboardPage(
                        key: state.pageKey,
                      );
                    },
                  ),
                  GoRoute(
                    path: procedureLogs,
                    name: procedureLogs,
                    builder: (context, state) {
                      return ProcedureLogsPage(
                        key: state.pageKey,
                      );
                    },
                  ),
                  GoRoute(
                    path: patientDirectory,
                    name: patientDirectory,
                    builder: (context, state) {
                      return PatientDirectoryPage(
                        key: state.pageKey,
                      );
                    },
                    routes: [
                      GoRoute(
                        path: newPatient,
                        name: newPatient,
                        builder: (context, state) {
                          return NewPatientPage(
                            key: state.pageKey,
                          );
                        },
                      ),
                    ],
                  ),
                  GoRoute(
                    path: signatureRequests,
                    name: signatureRequests,
                    builder: (context, state) {
                      return SignatureRequestsPage(
                        key: state.pageKey,
                      );
                    },
                  ),
                  GoRoute(
                    path: proceduresAndCategories,
                    name: proceduresAndCategories,
                    builder: (context, state) {
                      return ProceduresAndCategoriesPage(
                        key: state.pageKey,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
