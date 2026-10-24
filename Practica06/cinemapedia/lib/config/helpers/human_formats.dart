import 'package:intl/intl.dart';

class HumanFormats {
  static String number(double number, [int decimals = 0]) {
    return NumberFormat.compactCurrency(
      decimalDigits: decimals,
      symbol: '',
      locale: 'en',
    ).format(number);
  }

  static String shortDate(DateTime? date, {String locale = 'es'}) {
    if (date == null) return '—';
    try {
      final format = DateFormat.yMMMd(locale);
      return format.format(date);
    } catch (_) {
      return DateFormat('yyyy-MM-dd').format(date);
    }
  }
}
