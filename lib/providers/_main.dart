import 'package:flutter/material.dart';
import 'package:logoboko/api/auth_api.dart';
import 'package:logoboko/api/surgical_roles_api.dart';
import 'package:logoboko/providers/px_auth.dart';
import 'package:logoboko/providers/px_surgical_roles.dart';
import 'package:logoboko/providers/px_theme.dart';
import 'package:logoboko/router/router.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

final List<SingleChildWidget> providers = [
  ChangeNotifierProvider(
    create: (context) => PxAuth(
      api: const AuthApi(),
    ),
  ),
  ChangeNotifierProvider.value(
    value: AppRouter.router.routeInformationProvider,
  ),
  ChangeNotifierProvider.value(
    value: PxTheme(),
  ),
  ChangeNotifierProvider(
    create: (context) => PxSurgicalRoles(
      api: const SurgicalRolesApi(),
    ),
  ),
];
