import 'package:equatable/equatable.dart';

class Patient extends Equatable {
  const Patient({
    required this.id,
    required this.user_id,
    required this.name,
    required this.dob,
    required this.sex,
    required this.national_id,
    required this.mobile_no,
    required this.status,
    required this.created,
  });
  factory Patient.fromJson(Map<String, dynamic> map) {
    return Patient(
      id: map['id'] as String,
      user_id: map['user_id'] as String,
      name: map['name'] as String,
      dob: DateTime.parse(map['dob'] as String),
      sex: map['sex'] as String,
      national_id: map['national_id'] as String,
      mobile_no: map['mobile_no'] as String,
      status: Map<String, dynamic>.from(
        map['status'] as Map<String, dynamic>,
      ),
      created: DateTime.parse(map['created'] as String),
    );
  }

  final String id;
  final String user_id;
  final String name;
  final DateTime dob;
  final String sex;
  final String national_id;
  final String mobile_no;
  final Map<String, dynamic> status;
  final DateTime created;

  Patient copyWith({
    String? id,
    String? user_id,
    String? name,
    DateTime? dob,
    String? sex,
    String? national_id,
    String? mobile_no,
    Map<String, dynamic>? status,
    DateTime? created,
  }) {
    return Patient(
      id: id ?? this.id,
      user_id: user_id ?? this.user_id,
      name: name ?? this.name,
      dob: dob ?? this.dob,
      sex: sex ?? this.sex,
      national_id: national_id ?? this.national_id,
      mobile_no: mobile_no ?? this.mobile_no,
      status: status ?? this.status,
      created: created ?? this.created,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'user_id': user_id,
      'name': name,
      'dob': dob.toIso8601String(),
      'sex': sex,
      'national_id': national_id,
      'mobile_no': mobile_no,
      'status': status,
    };
  }

  @override
  bool get stringify => true;

  @override
  List<Object> get props {
    return [
      id,
      user_id,
      name,
      dob,
      sex,
      national_id,
      mobile_no,
      status,
      created,
    ];
  }
}
