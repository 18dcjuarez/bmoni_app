import 'dart:async';

import 'package:bmoni_app/core/utils/result.dart';
import 'package:bmoni_app/features/transfer/domain/entities/quote.dart';
import 'package:bmoni_app/features/transfer/presentation/providers/transfer_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class QuoteController extends Notifier<AsyncValue<Quote?>> {
  Timer? _debounce;
  int _requestId = 0;

  @override
  AsyncValue<Quote?> build() {
    ref.onDispose(() => _debounce?.cancel());
    return const AsyncData(null);
  }

  void onAmountChanged(String raw) {
    _debounce?.cancel();
    final amount = raw.trim();

    if (amount.isEmpty) {
      state = const AsyncData(null);
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 400), () => _fetch(amount));
  }

  Future<void> _fetch(String amount) async {
    final id = ++_requestId;
    state = const AsyncLoading();

    final result = await ref.read(transferRepositoryProvider).getQuote(amount);

    if (id != _requestId) return;

    switch (result) {
      case Success(:final value):
        state = AsyncData(value);
      case Failed(:final failure):
        state = AsyncError(failure, StackTrace.current);
    }
  }

  /// Clears any pending fetch and returns to the neutral "no quote" state.
  void reset() {
    _debounce?.cancel();
    _requestId++; // invalidate any in-flight response
    state = const AsyncData(null);
  }
}

final quoteControllerProvider =
    NotifierProvider.autoDispose<QuoteController, AsyncValue<Quote?>>(
      QuoteController.new,
    );
