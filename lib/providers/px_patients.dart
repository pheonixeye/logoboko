import 'dart:async';

import 'package:flutter/material.dart';
import 'package:logoboko/api/patients_api.dart';
import 'package:logoboko/models/api_result.dart';
import 'package:logoboko/models/patient.dart';

class PxPatients extends ChangeNotifier {
  PxPatients({required this.api}) {
    unawaited(init());
  }

  final PatientsApi api;

  ApiResult<List<Patient>>? _data;
  ApiResult<List<Patient>>? get data => _data;

  static const perPage = 10;

  int _page = 1;
  int get page => _page;

  Future<void> init() async {
    _data = await api.fetchPatients(
      page: page,
      perPage: perPage,
    );
    notifyListeners();
  }

  Future<void> Function() get retry => init;

  Future<void> createPatientProfile(Patient patient) async {
    final result = await api.createPatientProfile(patient);

    final patientCreateResult = (result as ApiDataResult<Patient>).data;

    (_data as ApiDataResult<List<Patient>>?)?.data.add(patientCreateResult);

    (_data as ApiDataResult<List<Patient>>?)?.data.sort(
      (a, b) => a.created.isAfter(b.created) ? 0 : 1,
    );

    notifyListeners();
  }

  Future<void> updatePatientProfile({
    required String id,
    required String key,
    required dynamic value,
  }) async {
    final result = await api.updatePatientProfile(
      id: id,
      key: key,
      value: value,
    );

    final patientupdateResult = (result as ApiDataResult<Patient>).data;

    final index = (_data as ApiDataResult<List<Patient>>?)?.data.indexWhere(
      (e) => e.id == id,
    );

    if (index != null) {
      (_data as ApiDataResult<List<Patient>>?)?.data[index] =
          patientupdateResult;

      notifyListeners();
    }
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _toggleLoading() {
    _isLoading = !_isLoading;
    notifyListeners();
  }

  Future<void> fetchMoreRecords() async {
    _page++;
    if (_data != null) {
      _toggleLoading();
      final result = await api.fetchPatients(
        page: page,
        perPage: perPage,
      );
      if (result is ApiDataResult) {
        final fetchedData = (result as ApiDataResult<List<Patient>>).data;
        (_data as ApiDataResult<List<Patient>>?)?.data.addAll(fetchedData);
        (_data as ApiDataResult<List<Patient>>?)?.data.sort(
          (a, b) => a.created.isAfter(b.created) ? 0 : 1,
        );
        _toggleLoading();
        notifyListeners();
      }
    }
  }
}
