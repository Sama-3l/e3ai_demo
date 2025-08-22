class Methods {
  static String formatNumber(double value) {
    // Round to 1 decimal place first
    double rounded = double.parse(value.toStringAsFixed(1));

    // If it's a whole number, return int
    if (rounded == rounded.toInt()) {
      return rounded.toInt().toString();
    } else {
      return rounded.toString();
    }
  }
}
