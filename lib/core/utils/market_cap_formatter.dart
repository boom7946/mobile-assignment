class MarketCapFormatter {
  MarketCapFormatter._();

  static String format(String value) {
    final number = double.tryParse(value) ?? 0;

    if (number >= 1e12) {
      return '${(number / 1e12).toStringAsFixed(2)} trillion';
    }

    if (number >= 1e9) {
      return '${(number / 1e9).toStringAsFixed(2)} billion';
    }

    if (number >= 1e6) {
      return '${(number / 1e6).toStringAsFixed(2)} million';
    }

    return number.toStringAsFixed(2);
  }
}
