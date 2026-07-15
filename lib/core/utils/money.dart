enum Currency { mxn, usd }

Currency _parseCurrency(String code) => switch (code) {
  'MXN' => Currency.mxn,
  'USD' => Currency.usd,
  _ => throw FormatException('Unknown currency: $code'),
};

/// Money is always an integer number of minor units (centavos) + a currency.
/// Never a double. Formatting is done with integer math only.
class Money {
  final Currency currency;
  final int minorUnits; // centavos

  const Money({required this.currency, required this.minorUnits});

  factory Money.fromJson(Map<String, dynamic> json) {
    return Money(
      currency: _parseCurrency(json['currency'] as String),
      minorUnits: (json['minorUnits'] as num).toInt(),
    );
  }

  String get code => switch (currency) {
    Currency.mxn => 'MXN',
    Currency.usd => 'USD',
  };

  /// "100050" -> "1,000.50". Integer math, no floating point.
  String get amount {
    final sign = minorUnits < 0 ? '-' : '';
    final abs = minorUnits.abs();
    final whole = _group(abs ~/ 100);
    final frac = (abs % 100).toString().padLeft(2, '0');
    return '$sign$whole.$frac';
  }

  /// "$1,000.50 MXN"
  String get formatted => '\$$amount $code';

  static String _group(int n) {
    final s = n.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}
