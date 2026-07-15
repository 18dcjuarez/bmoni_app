import 'package:bmoni_app/core/network/api_client.dart';
import 'package:bmoni_app/features/transfer/data/mappers.dart';
import 'package:bmoni_app/features/transfer/domain/entities/quote.dart';
import 'package:bmoni_app/features/transfer/domain/entities/transfer.dart';
import 'package:dio/dio.dart';

class RemoteDataSource {
  final ApiClient client;
  const RemoteDataSource(this.client);

  Future<Quote> getQuote(String amount) async {
    final res = await client.dio.get(
      '/v1/quote',
      queryParameters: {'amount': amount},
    );
    return quoteFromJson(res.data as Map<String, dynamic>);
  }

  Future<Transfer> createTransfer({
    required String quoteId,
    required String idempotencyKey,
  }) async {
    final res = await client.dio.post(
      '/v1/transfers',
      data: {'quoteId': quoteId},
      options: Options(headers: {'Idempotency-Key': idempotencyKey}),
    );
    return transferFromJson(res.data as Map<String, dynamic>);
  }
}
