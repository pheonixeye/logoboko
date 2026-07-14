import 'package:flutter/material.dart';
import 'package:logoboko/models/dashboard_dummy.dart';

class CaseViewCard extends StatelessWidget {
  const CaseViewCard({required this.dummy, super.key});
  final DashboardDummy dummy;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffF7F9FB),
        borderRadius: BorderRadius.circular(0),
        boxShadow: const [
          BoxShadow(
            color: Color(0xffE2E8F0),
            offset: Offset(1, 1),
            blurRadius: 1,
            spreadRadius: 1,
          ),
          BoxShadow(
            color: Color(0xffE2E8F0),
            offset: Offset(-1, -1),
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 8,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xffE6E8EA),
                    borderRadius: BorderRadius.circular(0),
                  ),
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
                  dummy.date.toIso8601String(),
                  style: const TextStyle(
                    color: Color(0xff515258),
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
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xffD8E2FF),
                    borderRadius: BorderRadius.circular(0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text(
                      dummy.category,
                      style: const TextStyle(
                        color: Color(0xff001A42),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xffD8DADC),
                    borderRadius: BorderRadius.circular(0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text(
                      dummy.isEmergeny,
                      style: const TextStyle(
                        color: Color(0xff45464D),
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
                    Container(
                      decoration: BoxDecoration(
                        color: Color(_isCompleted ? 0xffDCFCE7 : 0xffECEEF0),
                        borderRadius: BorderRadius.circular(50),
                      ),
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
                              color: Color(
                                _isCompleted ? 0xff2E7749 : 0xff45464D,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              dummy.status,
                              style: TextStyle(
                                color: _isCompleted
                                    ? const Color(0xff2E7749)
                                    : const Color(0xff45464D),
                              ),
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
                        color: Color(0xffCCCDD3),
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
