import 'package:intl/intl.dart';

class DateTimeUtils {
  /// format date from ISO 8601 string to a readable format
  static String formatDateOnly(DateTime date) {
    final DateFormat formatter = DateFormat('d MMMM yyyy');
    return formatter.format(date);
  }
}