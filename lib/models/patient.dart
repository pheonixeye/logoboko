import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';
import 'package:logoboko/utils/app_constants.dart';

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

  Patient copyWith({
    String? id,
    String? user_id,
    String? name,
    DateTime? dob,
    String? sex,
    String? national_id,
    String? mobile_no,
    Map<String, dynamic>? status,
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
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'user_id': user_id,
      'name': name,
      'dob': dob.millisecondsSinceEpoch,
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
    ];
  }
}

final List<Patient> dummyPatients = [
  Patient(
    id: 'uj2qnlcdjyz2abh',
    user_id: 'tebavkbwtwkj6me',
    name: 'Mohammed Ali Soliman Ahmed',
    dob: DateTime(1977, 03, 05),
    sex: 'male',
    national_id: '27703050103832',
    mobile_no: '01002355475',
    status: {
      DateFormat(AppConstants.App_DateFormat, 'en').format(DateTime.now()):
          'In-Patient',
    },
  ),
  Patient(
    id: 'xf8t0mjx7hfhg1v',
    user_id: 'tebavkbwtwkj6me',
    name: 'Ahmed Hassan El Morsy Ali',
    dob: DateTime(1982, 05, 12),
    sex: 'male',
    national_id: '28205120103832',
    mobile_no: '01223544487',
    status: {
      DateFormat(AppConstants.App_DateFormat, 'en').format(DateTime.now()):
          'Discharged',
    },
  ),
  Patient(
    id: 'xf8t0mjx7hfhg1v',
    user_id: 'tebavkbwtwkj6me',
    name: 'Hanan Yousry Ahmed Salem',
    dob: DateTime(1999, 01, 25),
    sex: 'female',
    national_id: '29901250103832',
    mobile_no: '01555326587',
    status: {
      DateFormat(AppConstants.App_DateFormat, 'en').format(DateTime.now()):
          'Post-Op',
    },
  ),
];
