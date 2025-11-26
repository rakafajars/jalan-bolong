import 'package:intl/intl.dart';

/// Utility class for formatting data
class Formatters {
  Formatters._();

  /// Format currency (Indonesian Rupiah)
  static String currency(num amount) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  /// Format date (dd MMM yyyy)
  static String date(DateTime date) {
    final formatter = DateFormat('dd MMM yyyy', 'id_ID');
    return formatter.format(date);
  }

  /// Format date with time (dd MMM yyyy HH:mm)
  static String dateTime(DateTime date) {
    final formatter = DateFormat('dd MMM yyyy HH:mm', 'id_ID');
    return formatter.format(date);
  }

  /// Format time (HH:mm)
  static String time(DateTime date) {
    final formatter = DateFormat('HH:mm', 'id_ID');
    return formatter.format(date);
  }

  /// Format phone number (Indonesian format)
  static String phone(String phone) {
    // Remove all non-numeric characters
    final cleaned = phone.replaceAll(RegExp(r'\D'), '');

    if (cleaned.startsWith('62')) {
      // Format: +62 812-3456-7890
      if (cleaned.length >= 11) {
        return '+${cleaned.substring(0, 2)} ${cleaned.substring(2, 5)}-${cleaned.substring(5, 9)}-${cleaned.substring(9)}';
      }
    } else if (cleaned.startsWith('0')) {
      // Format: 0812-3456-7890
      if (cleaned.length >= 10) {
        return '${cleaned.substring(0, 4)}-${cleaned.substring(4, 8)}-${cleaned.substring(8)}';
      }
    }

    return phone;
  }

  /// Format number with thousand separator
  static String number(num value) {
    final formatter = NumberFormat('#,###', 'id_ID');
    return formatter.format(value);
  }

  /// Format file size
  static String fileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
}
