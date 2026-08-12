import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:logoboko/helpers/national_id_parser.dart';
import 'package:logoboko/helpers/shell_function.dart';
import 'package:logoboko/models/patient.dart';
import 'package:logoboko/providers/px_auth.dart';
import 'package:logoboko/providers/px_patients.dart';
import 'package:logoboko/providers/px_theme.dart';
import 'package:provider/provider.dart';

class NewPatientPage extends StatefulWidget {
  const NewPatientPage({super.key});

  @override
  State<NewPatientPage> createState() => _NewPatientPageState();
}

class _NewPatientPageState extends State<NewPatientPage> {
  late final formKey = GlobalKey<FormState>();
  final ValueNotifier<String?> _sexNotifier = ValueNotifier(null);
  final ValueNotifier<int?> _nationalIdNotifier = ValueNotifier(null);
  late final TextEditingController nationalIdController;
  late final TextEditingController nameController;
  late final TextEditingController dobController;
  late final TextEditingController mobileNoController;
  DateTime? dateOfBirth;

  @override
  void initState() {
    super.initState();
    nationalIdController = TextEditingController();
    nameController = TextEditingController();
    dobController = TextEditingController();
    mobileNoController = TextEditingController();
  }

  @override
  void dispose() {
    nationalIdController.dispose();
    nameController.dispose();
    dobController.dispose();
    mobileNoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PxTheme>(
      builder: (context, t, _) {
        return Form(
          key: formKey,
          child: ListView(
            scrollCacheExtent: const ScrollCacheExtent.pixels(1500),
            children: [
              const SizedBox(height: 20),
              ListTile(
                title: Text(
                  'New Patient',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                subtitle: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Text("Create New Patient's Profiles"),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadiusDirectional.circular(
                      t.isDarkTheme ? 8 : 4,
                    ),
                    border: const Border(
                      left: BorderSide(
                        width: 4,
                        color: Colors.red,
                      ),
                    ),
                  ),
                  child: Card(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        ListTile(
                          title: Row(
                            spacing: 8,
                            children: [
                              Icon(
                                Icons.contact_emergency,
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                              Text(
                                'Identification',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineSmall,
                              ),
                            ],
                          ),
                          subtitle: const Divider(),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text('National Id'),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: nationalIdController,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  decoration: const InputDecoration(
                                    border: OutlineInputBorder(),
                                    hintText: 'Optional, eg. 29931020405368',
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return null;
                                    }
                                    if (value.length != 14) {
                                      return 'Enter a Valid National Id Of 14 Digits';
                                    }
                                    return null;
                                  },
                                  onChanged: (value) {
                                    _nationalIdNotifier.value = value.length;
                                  },
                                ),
                              ),

                              ValueListenableBuilder(
                                valueListenable: _nationalIdNotifier,
                                builder: (context, value, child) {
                                  if (value == 14) {
                                    return Row(
                                      children: [
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        IconButton(
                                          tooltip: 'AutoFill Date Of Birth',
                                          onPressed:
                                              nationalIdController
                                                  .text
                                                  .isNotEmpty
                                              ? () {
                                                  dateOfBirth =
                                                      NationalIdParser(
                                                        nationalId:
                                                            nationalIdController
                                                                .text,
                                                      ).parseId();
                                                  if (dateOfBirth != null) {
                                                    dobController.text =
                                                        DateFormat(
                                                          'dd-MM-yyyy',
                                                          'en',
                                                        ).format(dateOfBirth!);
                                                  }
                                                }
                                              : null,
                                          icon: const Icon(Icons.auto_awesome),
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                      ],
                                    );
                                  }
                                  return const SizedBox();
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadiusDirectional.circular(
                      t.isDarkTheme ? 8 : 4,
                    ),
                    border: const Border(
                      left: BorderSide(
                        width: 4,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  child: Card(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        ListTile(
                          title: Row(
                            spacing: 8,
                            children: [
                              Icon(
                                Icons.person,
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                              Text(
                                'Demographics',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineSmall,
                              ),
                            ],
                          ),
                          subtitle: const Divider(),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text('Name'),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: TextFormField(
                            controller: nameController,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: 'eg. Mohammed Ali Ahmed Mostafa',
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Enter Patient Name';
                              }
                              return null;
                            },
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text('Date Of Birth'),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: dobController,
                                  enabled: false,
                                  decoration: const InputDecoration(
                                    border: OutlineInputBorder(),
                                    hintText: 'eg. 29-05-2017',
                                  ),
                                  validator: (value) {
                                    if (value == null ||
                                        value.isEmpty ||
                                        dateOfBirth == null) {
                                      return "Select Patient's Date Of Birth";
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              IconButton(
                                onPressed: () async {
                                  dateOfBirth = await showDatePicker(
                                    context: context,
                                    initialDatePickerMode: DatePickerMode.year,
                                    firstDate: DateTime.now().subtract(
                                      const Duration(days: 36525),
                                    ),
                                    lastDate: DateTime.now(),
                                    currentDate: dateOfBirth ?? DateTime.now(),
                                  );
                                  if (dateOfBirth == null) {
                                    return;
                                  }
                                  dobController.text = DateFormat(
                                    'dd-MM-yyyy',
                                    'en',
                                  ).format(dateOfBirth!);
                                },
                                icon: const Icon(Icons.calendar_month),
                              ),
                              const SizedBox(width: 10),
                            ],
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text('Biological Sex'),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: ValueListenableBuilder(
                            valueListenable: _sexNotifier,
                            builder: (context, value, child) {
                              return FormField<String>(
                                builder: (field) {
                                  return Column(
                                    crossAxisAlignment: .start,
                                    spacing: 4,
                                    children: [
                                      RadioGroup<String>(
                                        onChanged: (value) {
                                          if (value != null) {
                                            _sexNotifier.value = value;
                                          }
                                        },
                                        groupValue: value,
                                        child: const Row(
                                          spacing: 8,
                                          children: [
                                            Expanded(
                                              child: RadioListTile(
                                                title: Text('Male'),
                                                value: 'Male',
                                              ),
                                            ),
                                            Expanded(
                                              child: RadioListTile(
                                                title: Text('Female'),
                                                value: 'Female',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (field.hasError)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 12,
                                          ),
                                          child: Text(
                                            field.errorText ?? '',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.error,
                                            ),
                                          ),
                                        ),
                                    ],
                                  );
                                },
                                validator: (value) {
                                  if (_sexNotifier.value == null) {
                                    return "Select Patient's Gender";
                                  }
                                  return null;
                                },
                                errorBuilder: (context, errorText) {
                                  return Text(errorText);
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadiusDirectional.circular(
                      t.isDarkTheme ? 8 : 4,
                    ),
                    border: const Border(
                      left: BorderSide(
                        width: 4,
                        color: Colors.green,
                      ),
                    ),
                  ),
                  child: Card(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        ListTile(
                          title: Row(
                            spacing: 8,
                            children: [
                              Icon(
                                Icons.mobile_friendly_rounded,
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                              Text(
                                'Contact',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineSmall,
                              ),
                            ],
                          ),
                          subtitle: const Divider(),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text('Mobile No'),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: TextFormField(
                            controller: mobileNoController,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: 'eg. 01xxyyyyzzz',
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Enter Patient's Mobile Number";
                              }
                              if (value.length != 11) {
                                return 'Enter a Valid Mobile Number Of 11 Digits';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: OutlinedButton(
                      onPressed: () {
                        GoRouter.of(context).pop();
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text('Cancel'),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        if (formKey.currentState != null &&
                            formKey.currentState!.validate()) {
                          final patient = Patient(
                            id: '',
                            user_id: context.read<PxAuth>().user_id,
                            name: nameController.text,
                            dob: dateOfBirth!,
                            sex: _sexNotifier.value!.toLowerCase(),
                            national_id: nationalIdController.text,
                            mobile_no: mobileNoController.text,
                            status: const {},
                            created: DateTime.now(),
                          );
                          await shellFunction(
                            () async {
                              await context
                                  .read<PxPatients>()
                                  .createPatientProfile(patient);
                            },
                          );
                          if (context.mounted) {
                            GoRouter.of(context).pop<Patient>(patient);
                          }
                        }
                      },
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text('Register Patient'),
                      ),
                      icon: const Icon(Icons.save),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
