// currency_formatter.dart
import 'package:intl/intl.dart';

String formatCurrency(double amount) {
  final formatter = NumberFormat.currency(locale: 'en_GB', symbol: '£');
  return formatter.format(amount);
}
