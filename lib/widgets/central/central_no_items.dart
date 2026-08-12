import 'package:flutter/material.dart';

class CentralNoItems extends StatelessWidget {
  const CentralNoItems({required this.message, super.key});
  final String message;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card.outlined(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Text(
            message,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
