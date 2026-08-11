class NationalIdParser {
  NationalIdParser({required this.nationalId});

  final String nationalId;

  DateTime? parseId() {
    if (nationalId.length != 14) {
      return null;
    }
    final milText = nationalId.substring(0, 1);
    final yearText = nationalId.substring(1, 3);
    final monthText = nationalId.substring(3, 5);
    final dayText = nationalId.substring(5, 7);

    final milInt = milText == '2' ? 19 : 20;
    final yearInt = int.parse('$milInt$yearText');
    final monthInt = int.parse(monthText);
    final dayInt = int.parse(dayText);

    return DateTime(yearInt, monthInt, dayInt);
  }
}
