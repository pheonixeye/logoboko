import 'package:flutter/material.dart';
import 'package:logoboko/models/navigation_model.dart';
import 'package:logoboko/router/router.dart';

const List<NavigationModel> pages = [
  NavigationModel(
    path: AppRouter.dashboard,
    title: 'Dashboard',
    icon: Icon(Icons.dashboard),
  ),
  NavigationModel(
    path: AppRouter.procedureLogs,
    title: 'Procedure Logs',
    icon: Icon(Icons.folder_copy),
  ),
  NavigationModel(
    path: AppRouter.patientDirectory,
    title: 'Patient Directory',
    icon: Icon(Icons.contact_emergency),
  ),
  NavigationModel(
    path: AppRouter.signatureRequests,
    title: 'Signature Requests',
    icon: Icon(Icons.edit_document),
  ),
  NavigationModel(
    path: AppRouter.proceduresAndCategories,
    title: 'Procedures / Categories',
    icon: Icon(Icons.cast_for_education_rounded),
  ),
];
