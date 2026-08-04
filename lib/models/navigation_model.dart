import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class NavigationModel extends Equatable {
  const NavigationModel({
    required this.path,
    required this.title,
    required this.icon,
  });
  final String path;
  final String title;
  final Icon icon;

  @override
  List<Object> get props => [
    path,
    title,
    icon,
  ];
}
