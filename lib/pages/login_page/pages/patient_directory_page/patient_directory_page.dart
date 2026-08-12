import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:logoboko/helpers/shell_function.dart';
import 'package:logoboko/models/api_result.dart';
import 'package:logoboko/models/patient.dart';
import 'package:logoboko/models/patient_status.dart';
import 'package:logoboko/pages/login_page/pages/patient_directory_page/patient_info_card.dart';
import 'package:logoboko/providers/px_patients.dart';
import 'package:logoboko/providers/px_theme.dart';
import 'package:logoboko/router/router.dart';
import 'package:logoboko/widgets/central/central_error.dart';
import 'package:logoboko/widgets/central/central_loading.dart';
import 'package:logoboko/widgets/central/central_no_items.dart';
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
              child: Consumer<PxPatients>(
                builder: (context, p, _) {
                  while (p.data == null) {
                    return const CentralLoading();
                  }
                  while (p.data is ApiErrorResult) {
                    final err = p.data! as ApiErrorResult;
                    return CentralError(
                      error: err.originalErrorMessage,
                      retry: p.retry,
                    );
                  }
                  final data = (p.data! as ApiDataResult<List<Patient>>).data;
                  while (data.isEmpty) {
                    return const CentralNoItems(
                      message: 'No Patients Found...',
                    );
                  }
                  return ListView(
                    scrollCacheExtent: const ScrollCacheExtent.pixels(1000),
                    padding: const EdgeInsets.all(16),
                    children: [
                      ...data.map((patient) {
                        final titleStyle = Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                            );
                        final infoStyle = Theme.of(
                          context,
                        ).textTheme.labelLarge;
                        final patientStatus = patient.status.values.isEmpty
                            ? PatientStatus.fromString('')
                            : PatientStatus.fromString(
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
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            await shellFunction(() async {
                              await p.fetchMoreRecords();
                            });
                          },
                          label: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Text('Load More Records'),
                          ),
                          icon: p.isLoading
                              ? const ButtonLoadingIndicatior()
                              : null,
                        ),
                      ),
                    ],
                  );
                },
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
                GoRouter.of(context).goNamed(AppRouter.newPatient);
              },
              child: const Icon(Icons.add),
            ),
          ),
        ),
      ],
    );
  }
}
