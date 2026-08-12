import 'package:logoboko/api/pb_helper.dart';
import 'package:logoboko/models/api_result.dart';
import 'package:logoboko/models/patient.dart';
import 'package:pocketbase/pocketbase.dart';

class PatientsApi {
  PatientsApi({required this.user_id});

  static const String collection = 'patients';

  final String user_id;

  Future<ApiResult<List<Patient>>> fetchPatients({
    required int page,
    required int perPage,
  }) async {
    try {
      final result = await PbHelper.pb
          .collection(collection)
          .getList(
            page: page,
            perPage: perPage,
            filter: "user_id = '$user_id'",
            sort: '-created',
          );
      final patients = result.items
          .map((e) => Patient.fromJson(e.toJson()))
          .toList();

      return ApiDataResult<List<Patient>>(data: patients);
    } on ClientException catch (e) {
      return ApiErrorResult<List<Patient>>(
        errorCode: e.statusCode,
        originalErrorMessage: e.response.toString(),
      );
    }
  }

  Future<ApiResult<Patient>> createPatientProfile(Patient patient) async {
    try {
      final result = await PbHelper.pb
          .collection(collection)
          .create(
            body: patient.toJson(),
          );
      final patientCreateResult = Patient.fromJson(result.toJson());

      return ApiDataResult<Patient>(data: patientCreateResult);
    } on ClientException catch (e) {
      return ApiErrorResult<Patient>(
        errorCode: e.statusCode,
        originalErrorMessage: e.response.toString(),
      );
    }
  }

  Future<ApiResult<Patient>> updatePatientProfile({
    required String id,
    required String key,
    required dynamic value,
  }) async {
    try {
      final result = await PbHelper.pb
          .collection(collection)
          .update(
            id,
            body: {
              'key': value,
            },
          );
      final patientUpdateResult = Patient.fromJson(result.toJson());

      return ApiDataResult<Patient>(data: patientUpdateResult);
    } on ClientException catch (e) {
      return ApiErrorResult<Patient>(
        errorCode: e.statusCode,
        originalErrorMessage: e.response.toString(),
      );
    }
  }
}
