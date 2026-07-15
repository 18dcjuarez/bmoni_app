import 'package:bmoni_app/core/utils/money.dart';

class Transfer {
  final String transferId;
  final String status;
  final String quoteId;
  final Money amountIn;
  final Money amountOut;
  final String rate;
  final DateTime createdAt;

  const Transfer({
    required this.transferId,
    required this.status,
    required this.quoteId,
    required this.amountIn,
    required this.amountOut,
    required this.rate,
    required this.createdAt,
  });
}
