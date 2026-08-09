import 'package:flutter/material.dart' show Color, Colors;

enum PatientStatus {
  unknown(
    status: 'Unknown',
    color: Colors.amber,
  ),
  inPatient(
    status: 'In-Patient',
    color: Colors.red,
  ),
  discharged(
    status: 'Discharged',
    color: Colors.grey,
  ),
  postOperative(
    status: 'Post-Op',
    color: Colors.blue,
  );

  final String status;
  final Color? color;
  const PatientStatus({
    required this.status,
    this.color,
  });

  factory PatientStatus.fromString(String? value) {
    return switch (value) {
      'In-Patient' => inPatient,
      'Discharged' => discharged,
      'Post-Op' => postOperative,
      _ => unknown,
    };
  }
}
