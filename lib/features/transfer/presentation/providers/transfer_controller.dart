import 'package:bmoni_app/core/utils/result.dart';
import 'package:bmoni_app/features/transfer/domain/entities/transfer.dart';
import 'package:bmoni_app/features/transfer/presentation/providers/transfer_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

class TransferController extends Notifier<AsyncValue<Transfer?>> {
  String? _idempotencyKey;

  @override
  AsyncValue<Transfer?> build() => const AsyncData(null);

  Future<void> submit(String quoteId) async {
    // Generate ONCE per operation; reuse on every retry so a dropped response
    // never double-charges. New confirmation session = new controller
    // (autoDispose) = fresh key.
    _idempotencyKey ??= const Uuid().v4();

    state = const AsyncLoading();

    final result = await ref
        .read(transferRepositoryProvider)
        .createTransfer(quoteId: quoteId, idempotencyKey: _idempotencyKey!);

    switch (result) {
      case Success(:final value):
        state = AsyncData(value);
      case Failed(:final failure):
        state = AsyncError(failure, StackTrace.current);
    }
  }
}

final transferControllerProvider =
    NotifierProvider.autoDispose<TransferController, AsyncValue<Transfer?>>(
      TransferController.new,
    );
