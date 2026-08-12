import 'dart:math';

import 'package:flutter_easyloading/flutter_easyloading.dart';

Future<void> shellFunction(
  Future<void> Function() toExecute,
) async {
  final length = EasyLoadingIndicatorType.values.length;
  final rand = Random.secure().nextInt(length);
  await EasyLoading.show(
    status: 'Loading...',
    options: EasyLoadingOptions(
      indicatorType: EasyLoadingIndicatorType.values.elementAt(rand),
    ),
  );
  try {
    await toExecute();
    await EasyLoading.dismiss();
    await EasyLoading.showToast(
      'Success...',
      dismissOnTap: true,
      duration: const Duration(
        seconds: 3,
      ),
    );
  } catch (e) {
    await EasyLoading.dismiss();
    await EasyLoading.showToast(
      'Error: $e',
      dismissOnTap: true,
      duration: const Duration(
        seconds: 10,
      ),
    );
  }
}
