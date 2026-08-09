import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:logoboko/models/patient.dart';
import 'package:logoboko/models/patient_status.dart';
import 'package:logoboko/utils/app_constants.dart';

class PatientInfoCard extends StatelessWidget {
  const PatientInfoCard({
    required this.patientStatus,
    required this.titleStyle,
    required this.infoStyle,
    required this.patient,
    required this.isDarkTheme,
    super.key,
  });
  final Patient patient;
  final PatientStatus patientStatus;
  final TextStyle? titleStyle;
  final TextStyle? infoStyle;
  final bool isDarkTheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadiusDirectional.circular(
            isDarkTheme ? 8 : 4,
          ),
          border: Border(
            left: BorderSide(
              color: patientStatus.color ?? Colors.black,
              width: 3,
            ),
          ),
        ),
        child: Card(
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              start: 16,
            ),
            child: Column(
              spacing: 4,
              crossAxisAlignment: .start,
              children: [
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      'PATIENT ID',
                      style: titleStyle,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        //TODO
                      },
                      icon: const Icon(Icons.phone),
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
                SelectableText(
                  patient.id,
                  style: infoStyle,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      'NAME',
                      style: titleStyle,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        //TODO
                      },
                      icon: const Icon(Icons.edit),
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
                Row(
                  spacing: 8,
                  children: [
                    IconButton.filledTonal(
                      style: IconButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                      ),
                      onPressed: null,
                      icon: patient.sex == 'male'
                          ? const Icon(
                              Icons.male,
                              color: Colors.blue,
                            )
                          : const Icon(
                              Icons.female,
                              color: Colors.red,
                            ),
                    ),
                    SelectableText(
                      patient.name,
                      style: Theme.of(
                        context,
                      ).textTheme.labelLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      'DATE OF BIRTH',
                      style: titleStyle,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        //TODO
                      },
                      icon: const Icon(Icons.calendar_month),
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
                SelectableText(
                  DateFormat(
                    AppConstants.App_DateFormat,
                    'en',
                  ).format(patient.dob),
                  style: infoStyle,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      'RECENT CASE',
                      style: titleStyle,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        //TODO
                      },
                      icon: const Icon(Icons.add),
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
                SelectableText(
                  'Hip Arthroplasty',
                  style: Theme.of(
                    context,
                  ).textTheme.labelLarge,
                ),
                SelectableText(
                  DateFormat(
                    AppConstants.App_DateFormat,
                    'en',
                  ).format(patient.dob),
                  style: infoStyle,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Card(
                      color: patientStatus.color?.withValues(
                        alpha: 0.1,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Text(
                          patient.status.values.last.toString(),
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: patientStatus.color,
                              ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        //TODO
                      },
                      icon: const Icon(Icons.arrow_forward_ios),
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
