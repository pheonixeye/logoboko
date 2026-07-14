import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

class DashboardDummy extends Equatable {
  const DashboardDummy({
    required this.id,
    required this.patientNumber,
    required this.date,
    required this.operation,
    required this.category,
    required this.isEmergeny,
    required this.status,
  });
  final String id;
  final String patientNumber;
  final DateTime date;
  final String operation;
  final String category;
  final String isEmergeny;
  final String status;

  @override
  List<Object?> get props => [
    id,
    patientNumber,
    date,
    operation,
    category,
    isEmergeny,
    status,
  ];

  static final List<DashboardDummy> items = [
    DashboardDummy(
      id: const Uuid().v4(),
      patientNumber: Random.secure().nextInt(9999).toString(),
      date: DateTime.now(),
      operation: 'Appendectomy',
      category: 'General Surgery',
      isEmergeny: 'Emergency',
      status: 'Completed',
    ),
    DashboardDummy(
      id: const Uuid().v4(),
      patientNumber: Random.secure().nextInt(9999).toString(),
      date: DateTime.now(),
      operation: 'Laparoscopic Cholecystectomy',
      category: 'General Surgery',
      isEmergeny: 'Elective',
      status: 'Draft',
    ),
    DashboardDummy(
      id: const Uuid().v4(),
      patientNumber: Random.secure().nextInt(9999).toString(),
      date: DateTime.now(),
      operation: 'Inguinal Hernia Repair',
      category: 'General Surgery',
      isEmergeny: 'Elective',
      status: 'Completed',
    ),
  ];
}
