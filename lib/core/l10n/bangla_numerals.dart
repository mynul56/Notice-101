import 'package:flutter/widgets.dart';

/// Converts ASCII digits to Bangla numerals when [locale] is Bangla (`bn`).
String localizeDigits(String input, Locale locale) {
  if (locale.languageCode != 'bn') {
    return input;
  }
  const banglaDigits = <String>[
    '০',
    '১',
    '২',
    '৩',
    '৪',
    '৫',
    '৬',
    '৭',
    '৮',
    '৯',
  ];
  final buffer = StringBuffer();
  for (final codeUnit in input.codeUnits) {
    if (codeUnit >= 48 && codeUnit <= 57) {
      buffer.write(banglaDigits[codeUnit - 48]);
    } else {
      buffer.writeCharCode(codeUnit);
    }
  }
  return buffer.toString();
}
