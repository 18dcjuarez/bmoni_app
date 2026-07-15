import 'package:bmoni_app/core/utils/result.dart';
import 'package:bmoni_app/features/transfer/domain/entities/quote.dart';
import 'package:bmoni_app/features/transfer/domain/entities/transfer.dart';

abstract interface class TransferRepository {
  Future<Result<Quote>> getQuote(String amount);

  Future<Result<Transfer>> createTransfer({
    required String quoteId,
    required String idempotencyKey,
  });
}
