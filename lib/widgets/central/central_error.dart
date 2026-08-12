import 'package:flutter/material.dart';
import 'package:logoboko/helpers/shell_function.dart';
import 'package:logoboko/utils/app_assets.dart';

class CentralError extends StatelessWidget {
  const CentralError({
    required this.error,
    required this.retry,
    super.key,
  });
  final String error;
  final Future<void> Function() retry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Card.outlined(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 12,
              children: [
                Image.asset(AppAssets.logo, width: 75, height: 75),
                Text(
                  error,
                  textAlign: TextAlign.center,
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    await shellFunction(() async {
                      await retry();
                    });
                  },
                  label: const Text('Retry'),
                  icon: Icon(Icons.refresh, color: Colors.green.shade100),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
