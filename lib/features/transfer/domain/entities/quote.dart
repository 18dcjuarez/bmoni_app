import 'package:bmoni_app/core/utils/money.dart';

class Quote {
  final String quoteId;
  final Money amountIn;
  final Money fee;
  final Money netIn;
  final String rate;
  final Money amountOut;
  final String rateSource;
  final DateTime expiresAt;

  const Quote({
    required this.quoteId,
    required this.amountIn,
    required this.fee,
    required this.netIn,
    required this.rate,
    required this.amountOut,
    required this.rateSource,
    required this.expiresAt,
  });

  bool get isExpired => DateTime.now().isAfter(expiresAt);
}
