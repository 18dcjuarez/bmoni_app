import 'package:bmoni_app/core/error/failures.dart';
import 'package:bmoni_app/core/network/api_exception_mapper.dart';
import 'package:bmoni_app/core/utils/result.dart';
import 'package:bmoni_app/features/transfer/data/remote_data_source.dart';
import 'package:bmoni_app/features/transfer/domain/entities/quote.dart';
import 'package:bmoni_app/features/transfer/domain/entities/transfer.dart';
import 'package:bmoni_app/features/transfer/domain/repositories/transfer_repository.dart';
import 'package:dio/dio.dart';

class TransferRepositoryImpl implements TransferRepository {
  final RemoteDataSource remote;
  const TransferRepositoryImpl(this.remote);

  @override
  Future<Result<Quote>> getQuote(String amount) async {
    try {
      return Success(await remote.getQuote(amount));
    } on DioException catch (e) {
      return Failed(mapDioException(e, onCode: _quoteFailure));
    } catch (_) {
      return Failed(const ServerFailure());
    }
  }

  @override
  Future<Result<Transfer>> createTransfer({
    required String quoteId,
    required String idempotencyKey,
  }) async {
    try {
      return Success(
        await remote.createTransfer(
          quoteId: quoteId,
          idempotencyKey: idempotencyKey,
        ),
      );
    } on DioException catch (e) {
      return Failed(mapDioException(e, onCode: _quoteFailure));
    } catch (_) {
      return Failed(const ServerFailure());
    }
  }
}

Failure? _quoteFailure(String code, String? message) => switch (code) {
  'QUOTE_EXPIRED' => const QuoteExpiredFailure(),
  'QUOTE_ALREADY_CONSUMED' ||
  'IDEMPOTENCY_KEY_CONFLICT' => const QuoteAlreadyUsedFailure(),
  'QUOTE_NOT_FOUND' => const QuoteNotFoundFailure(),
  'IDEMPOTENCY_KEY_MISSING' => ValidationFailure(message ?? 'Invalid request.'),
  _ => null, // not ours -> let core handle it
};
