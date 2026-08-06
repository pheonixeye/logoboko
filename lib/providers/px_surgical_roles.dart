import 'dart:async';

import 'package:flutter/material.dart';
import 'package:logoboko/api/surgical_roles_api.dart';
import 'package:logoboko/models/api_result.dart';
import 'package:logoboko/models/surgical_role.dart';

class PxSurgicalRoles extends ChangeNotifier {
  PxSurgicalRoles({required this.api}) {
    unawaited(_init());
  }

  final SurgicalRolesApi api;

  ApiResult<List<SurgicalRole>>? _roles;
  ApiResult<List<SurgicalRole>>? get roles => _roles;

  Future<void> _init() async {
    _roles = await api.fetchSurgicalRoles();
    notifyListeners();
  }

  Future<void> get retry async => _init();
}
