import 'package:bmoni_app/core/config/app_config.dart';
import 'package:bmoni_app/core/network/api_client.dart';
import 'package:bmoni_app/features/transfer/data/remote_data_source.dart';
import 'package:bmoni_app/features/transfer/data/transfer_repository_impl.dart';
import 'package:bmoni_app/features/transfer/domain/repositories/transfer_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(baseUrl: AppConfig.baseUrl);
});

final remoteDataSourceProvider = Provider<RemoteDataSource>((ref) {
  return RemoteDataSource(ref.watch(apiClientProvider));
});

final transferRepositoryProvider = Provider<TransferRepository>((ref) {
  return TransferRepositoryImpl(ref.watch(remoteDataSourceProvider));
});
