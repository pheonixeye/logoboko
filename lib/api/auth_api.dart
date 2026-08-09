import 'package:logoboko/api/pb_helper.dart';
import 'package:logoboko/exceptions/auth_exception.dart';
import 'package:logoboko/exceptions/hive_store_exception.dart';
import 'package:logoboko/models/user.dart';
import 'package:logoboko/services/hive_service.dart';
import 'package:pocketbase/pocketbase.dart';

class AuthApi {
  const AuthApi();

  static const String collection = 'users';

  //# normal login flow
  Future<User?> loginWithEmailAndPassword(
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    RecordAuth? result;
    try {
      result = await PbHelper.pb
          .collection(collection)
          .authWithPassword(
            email,
            password,
          );
    } on ClientException catch (e) {
      throw AuthException(e.originalError.toString());
    }

    if (rememberMe) {
      try {
        await HiveService().add('token', result.token);
      } on HiveStoreException catch (_) {
        rethrow;
      }
    }
    return User.fromRecordAuth(result);
  }

  //# remember me login flow
  Future<User?> loginWithToken() async {
    RecordAuth? result;
    String? token;
    try {
      token = HiveService().get('token');
    } on HiveStoreException catch (_) {
      rethrow;
      // return null;
    }
    if (token != null) {
      PbHelper.pb.authStore.save(token, null);

      try {
        result = await PbHelper.pb.collection(collection).authRefresh();
      } on ClientException catch (e) {
        throw AuthException(e.originalError.toString());
      }
      return User.fromRecordAuth(result);
    }
    throw AuthException('Unknown Error...');
  }

  Future<void> requestResetPassword(String email) async {
    try {
      await PbHelper.pb.collection(collection).requestPasswordReset(email);
    } on ClientException catch (e) {
      throw AuthException(e.originalError.toString());
    }
  }

  Future<void> logout() async {
    PbHelper.pb.authStore.clear();
    await HiveService().remove('token');
  }

  Future<void> updateFcmToken({
    required String id,
    required String? fcmToken,
  }) async {
    await PbHelper.pb
        .collection(collection)
        .update(
          id,
          body: {
            'fcm_token': fcmToken,
          },
        );
  }
}
