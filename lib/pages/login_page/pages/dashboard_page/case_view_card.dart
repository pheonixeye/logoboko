import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:logoboko/models/dashboard_dummy.dart';
import 'package:logoboko/utils/app_constants.dart';

class CaseViewCard extends StatelessWidget {
  const CaseViewCard({required this.dummy, super.key});
  final DashboardDummy dummy;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 8,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text(
                      'Patient #${dummy.patientNumber}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Text(
                  DateFormat(
                    AppConstants.App_DateFormat,
                  ).format(dummy.date),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            Text(
              dummy.operation,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              spacing: 8,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text(
                      dummy.category,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text(
                      dummy.isEmergeny,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Builder(
              builder: (context) {
                final _isCompleted = dummy.status == 'Completed';
                return Row(
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(width: 8),
                            Icon(
                              _isCompleted
                                  ? Icons.check_circle_outline
                                  : Icons.edit_document,
                              size: 12,
                              // color: Color(
                              //   _isCompleted ? 0xff2E7749 : 0xff45464D,
                              // ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              dummy.status,
                              // style: TextStyle(
                              //   color: _isCompleted
                              //       ? const Color(0xff2E7749)
                              //       : const Color(0xff45464D),
                              // ),
                            ),
                            const SizedBox(width: 8),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
