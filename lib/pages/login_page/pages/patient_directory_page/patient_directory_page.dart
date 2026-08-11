import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:logoboko/models/patient.dart';
import 'package:logoboko/models/patient_status.dart';
import 'package:logoboko/pages/login_page/pages/patient_directory_page/patient_info_card.dart';
import 'package:logoboko/providers/px_theme.dart';
import 'package:logoboko/router/router.dart';
import 'package:provider/provider.dart';

class PatientDirectoryPage extends StatelessWidget {
  const PatientDirectoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentGeometry.center,
      children: [
        Column(
          crossAxisAlignment: .start,
          children: [
            const SizedBox(height: 20),
            ListTile(
              title: Text(
                'Patient Directory',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              subtitle: const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text('Clinical Records And Operative Histories'),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    label: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text('Filter'),
                    ),
                    icon: const Icon(Icons.filter_list),
                  ),
                ),
                const SizedBox(width: 8),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    label: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text('Sort'),
                    ),
                    icon: const Icon(Icons.sort),
                  ),
                ),
                const SizedBox(width: 16),
              ],
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: TextFormField(
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search by ID / NAME / PHONE...',
                  hintStyle: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            ),
            Expanded(
              child: ListView(
                scrollCacheExtent: const ScrollCacheExtent.pixels(1000),
                padding: const EdgeInsets.all(16),
                children: [
                  ...dummyPatients.map((patient) {
                    final titleStyle = Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(
                          fontWeight: FontWeight.bold,
                        );
                    final infoStyle = Theme.of(context).textTheme.labelLarge;
                    final patientStatus = PatientStatus.fromString(
                      patient.status.values.last.toString(),
                    );
                    final pxTheme = context.read<PxTheme>();
                    return PatientInfoCard(
                      patientStatus: patientStatus,
                      titleStyle: titleStyle,
                      infoStyle: infoStyle,
                      patient: patient,
                      isDarkTheme: pxTheme.isDarkTheme,
                    );
                  }),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text('Load More Records'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        Align(
          alignment: AlignmentGeometry.bottomEnd,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: FloatingActionButton(
              tooltip: 'Add New Patient',
              heroTag: 'add-new-patient-tag',
              onPressed: () async {
                final patient = await GoRouter.of(
                  context,
                ).pushNamed<Patient?>(AppRouter.newPatient);
                if (patient == null) {
                  return;
                }
                print(patient.dob);
              },
              child: const Icon(Icons.add),
            ),
          ),
        ),
      ],
    );
  }
}
