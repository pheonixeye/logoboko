import 'package:equatable/equatable.dart';

class SurgicalRole extends Equatable {
  final String id;
  final String title;
  final String description;

  const SurgicalRole({
    required this.id,
    required this.title,
    required this.description,
  });

  SurgicalRole copyWith({
    String? id,
    String? title,
    String? description,
  }) {
    return SurgicalRole(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'description': description,
    };
  }

  factory SurgicalRole.fromJson(Map<String, dynamic> map) {
    return SurgicalRole(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object> get props => [id, title, description];
}
