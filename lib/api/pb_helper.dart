import 'package:pocketbase/pocketbase.dart';

class PbHelper {
  static final PocketBase pb = PocketBase(
    const String.fromEnvironment('PB_URL'),
  );
}
