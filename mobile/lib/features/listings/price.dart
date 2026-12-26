import 'package:flutter/services.dart';

/// "150 TL" veya "149.50 TL"
String formatPrice(double price) {
  final isWhole = price == price.roundToDouble();
  return '${price.toStringAsFixed(isWhole ? 0 : 2)} TL';
}

/// Kullanıcı virgül de nokta da yazabilir. Boşsa ya da sayı değilse null.
double? parsePrice(String text) => double.tryParse(text.replaceAll(',', '.'));

/// En çok 6 basamak ve 2 ondalık basamağa izin verir.
final priceInputFormatter = TextInputFormatter.withFunction(
  (oldValue, newValue) =>
      RegExp(r'^\d{0,6}([.,]\d{0,2})?$').hasMatch(newValue.text)
      ? newValue
      : oldValue,
);
