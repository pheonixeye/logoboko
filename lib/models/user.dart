import 'package:equatable/equatable.dart';
import 'package:pocketbase/pocketbase.dart';

class User extends Equatable {
  final String id;
  final RecordAuth auth;
  const User({
    required this.id,
    required this.auth,
  });

  User copyWith({
    String? id,
    RecordAuth? auth,
  }) {
    return User(
      id: id ?? this.id,
      auth: auth ?? this.auth,
    );
  }

  factory User.fromRecordAuth(RecordAuth auth) {
    return User(
      id: auth.record.id,
      auth: auth,
    );
  }

  String get name => auth.record.getStringValue('name');

  String get email => auth.record.getStringValue('email');

  bool get verified => auth.record.getBoolValue('verified');

  String get org_id => auth.record.getStringValue('org_id');

  String get speciality => auth.record.getStringValue('speciality');

  String get fcm_token => auth.record.getStringValue('fcm_token');

  Map<String, dynamic> get preferences =>
      auth.record.get<Map<String, dynamic>>('preferences');

  String get syndicate_id => auth.record.getStringValue('syndicate_id');

  String get avatar => auth.record.getStringValue('avatar');

  @override
  bool get stringify => true;

  @override
  List<Object> get props => [id, auth];
}
