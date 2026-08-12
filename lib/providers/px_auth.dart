import 'package:flutter/material.dart';
import 'package:logoboko/api/auth_api.dart';
import 'package:logoboko/models/user.dart';

class PxAuth extends ChangeNotifier {
  factory PxAuth({required AuthApi api}) {
    return _instance(api: api);
  }
  PxAuth._({required this.api});

  static PxAuth _instance({required AuthApi api}) => PxAuth._(api: api);

  final AuthApi api;

  User? _user;
  User? get user => _user;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _toggleLoading() {
    _isLoading = !_isLoading;
    notifyListeners();
  }

  Future<void> loginWithEmailAndPassword(
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    try {
      // String? _fcmToken = await context
      //     .read<PxFirebaseNotifications>()
      //     .getFcmToken;
      _toggleLoading();
      _user = await api.loginWithEmailAndPassword(
        email,
        password,
        rememberMe: rememberMe,
      );
      _toggleLoading();
      // if (_fcmToken != null) {
      //   await api.updateFcmToken(
      //     user_id: _user!.id,
      //     fcmToken: _fcmToken,
      //   );

      //   _user = _user?.copyWith(fcm_token: _fcmToken);
      // }
      notifyListeners();
    } catch (e) {
      _user = null;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> loginWithToken() async {
    try {
      // String? _fcmToken = await context
      //     .read<PxFirebaseNotifications>()
      //     .getFcmToken;
      _toggleLoading();
      _user = await api.loginWithToken();
      _toggleLoading();

      // print(_fcmToken);
      // if (_fcmToken != null) {
      //   await api.updateFcmToken(
      //     user_id: _user!.id,
      //     fcmToken: _fcmToken,
      //   );

      //   _user = _user?.copyWith(fcm_token: _fcmToken);
      // }
      notifyListeners();
    } catch (e) {
      _user = null;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> logout() async {
    await api.logout();
    _user = null;
    notifyListeners();
  }

  bool get isLoggedIn => _user != null;

  String get user_id => isLoggedIn ? _user!.id : '';

  Future<void> changePassword() async {
    if (_user != null) {
      await api.requestResetPassword(user!.email);
    }
  }
}
