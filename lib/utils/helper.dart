import 'package:intl/intl.dart';

class Helper {
  static String formatTanggal(String date) {
    final parsed = DateTime.parse(date);
    return DateFormat('dd MMM yyyy').format(parsed);
  }
}
