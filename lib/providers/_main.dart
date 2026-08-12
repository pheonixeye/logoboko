import 'package:logoboko/api/auth_api.dart';
import 'package:logoboko/api/patients_api.dart';
import 'package:logoboko/api/surgical_roles_api.dart';
import 'package:logoboko/providers/px_auth.dart';
import 'package:logoboko/providers/px_patients.dart';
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
  ProxyProvider<PxAuth, AppRouter>(
    update: (context, auth, router) => AppRouter(auth: auth),
  ),
  ChangeNotifierProvider.value(
    value: PxTheme(),
  ),
  ChangeNotifierProvider(
    create: (context) => PxSurgicalRoles(
      api: const SurgicalRolesApi(),
    ),
  ),
  ChangeNotifierProvider(
    create: (context) => PxPatients(
      api: PatientsApi(user_id: context.read<PxAuth>().user_id),
    ),
  ),
];
