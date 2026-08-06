import 'package:logoboko/api/pb_helper.dart';
import 'package:logoboko/models/api_result.dart';
import 'package:logoboko/models/surgical_role.dart';
import 'package:pocketbase/pocketbase.dart';

class SurgicalRolesApi {
  const SurgicalRolesApi();
  static const String collection = 'roles';

  Future<ApiResult<List<SurgicalRole>>> fetchSurgicalRoles() async {
    try {
      final result = await PbHelper.pb.collection(collection).getList();

      final surgicalRoles = result.items
          .map((e) => SurgicalRole.fromJson(e.toJson()))
          .toList();

      return ApiDataResult<List<SurgicalRole>>(data: surgicalRoles);
    } on ClientException catch (e) {
      return ApiErrorResult<List<SurgicalRole>>(
        errorCode: e.statusCode,
        originalErrorMessage: e.originalError.toString(),
      );
    }
  }
}
