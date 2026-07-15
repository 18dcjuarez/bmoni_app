import 'package:bmoni_app/core/utils/money.dart';
import 'package:bmoni_app/features/transfer/domain/entities/quote.dart';
import 'package:bmoni_app/features/transfer/domain/entities/transfer.dart';

Quote quoteFromJson(Map<String, dynamic> json) => Quote(
  quoteId: json['quoteId'] as String,
  amountIn: Money.fromJson(json['amountIn'] as Map<String, dynamic>),
  fee: Money.fromJson(json['fee'] as Map<String, dynamic>),
  netIn: Money.fromJson(json['netIn'] as Map<String, dynamic>),
  rate: json['rate'] as String,
  amountOut: Money.fromJson(json['amountOut'] as Map<String, dynamic>),
  rateSource: json['rateSource'] as String,
  expiresAt: DateTime.parse(json['expiresAt'] as String),
);

Transfer transferFromJson(Map<String, dynamic> json) => Transfer(
  transferId: json['transferId'] as String,
  status: json['status'] as String,
  quoteId: json['quoteId'] as String,
  amountIn: Money.fromJson(json['amountIn'] as Map<String, dynamic>),
  amountOut: Money.fromJson(json['amountOut'] as Map<String, dynamic>),
  rate: json['rate'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
);
