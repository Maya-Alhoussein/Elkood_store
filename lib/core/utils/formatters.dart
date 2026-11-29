import 'package:intl/intl.dart';

abstract class Formatters {
  static final _price = NumberFormat.currency(locale: 'en_US', symbol: r'$');

  static String price(double value) => _price.format(value);

  static String date(DateTime date, String locale) =>
      DateFormat.yMMMd(locale).add_jm().format(date);
}
