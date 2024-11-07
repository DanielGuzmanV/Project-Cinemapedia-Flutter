import 'package:intl/intl.dart';

class HumanFormats {

  // Nos sirve para formatear el numero
  static String number (double number, [int decimal = 0]) {

    final formattedNumber = NumberFormat.compactCurrency(
      decimalDigits: decimal,
      symbol: '',
      locale: 'en',
    ).format(number);

    return formattedNumber;
  }

}