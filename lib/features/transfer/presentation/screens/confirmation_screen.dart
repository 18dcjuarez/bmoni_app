import 'dart:async';
import 'package:bmoni_app/core/error/failures.dart';
import 'package:bmoni_app/features/transfer/domain/entities/quote.dart';
import 'package:bmoni_app/features/transfer/presentation/providers/quote_controller.dart';
import 'package:bmoni_app/features/transfer/presentation/providers/transfer_controller.dart';
import 'package:bmoni_app/features/transfer/presentation/widgets/confirmation_view_row_widget.dart';
import 'package:bmoni_app/features/transfer/presentation/widgets/fail_widget.dart';
import 'package:bmoni_app/features/transfer/presentation/widgets/success_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ConfirmationScreen extends ConsumerStatefulWidget {
  final Quote quote;
  const ConfirmationScreen({super.key, required this.quote});

  @override
  ConsumerState<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends ConsumerState<ConfirmationScreen> {
  Timer? _ticker;
  late Duration _remaining;

  @override
  void initState() {
    super.initState();
    _remaining = widget.quote.expiresAt.difference(DateTime.now());
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _remaining = widget.quote.expiresAt.difference(DateTime.now());
      });
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _requote() {
    ref.read(quoteControllerProvider.notifier).reset();
    context.go('/');
  }

  bool get _expired => _remaining.inSeconds <= 0;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(transferControllerProvider);

    // 1. Success terminal state.
    final transfer = state.value;
    if (transfer != null) return SuccessWidget(transfer: transfer);

    final failure = state is AsyncError && state.error is Failure
        ? state.error as Failure
        : null;

    // 2. Expired — local countdown ran out, or the server returned 410.

    if (_expired || failure is QuoteExpiredFailure) {
      return FailWidget(
        title: 'Quote expired',
        icon: Icons.timer_off_outlined,
        message:
            'This quote expired before you confirmed.\nRates change, so please request a new one.',
        onRequote: _requote,
      );
    }
    if (failure is QuoteAlreadyUsedFailure || failure is QuoteNotFoundFailure) {
      return FailWidget(
        title: 'Quote already used',
        icon: Icons.done_all,
        message:
            'This quote was already used for a transfer.\nStart a new one to send more money.',
        onRequote: _requote,
      );
    }

    // 3. Confirm flow: idle / loading / non-expiry error.
    final isLoading = state is AsyncLoading;
    final errorMessage = state is AsyncError
        ? (state.error as Failure).message
        : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Confirm transfer')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    ConfirmationViewRowWidget(
                      'You send',
                      widget.quote.amountIn.formatted,
                    ),
                    ConfirmationViewRowWidget(
                      'Fee',
                      widget.quote.fee.formatted,
                    ),
                    ConfirmationViewRowWidget(
                      'Rate',
                      '1 MXN = ${widget.quote.rate} USD',
                    ),
                    const Divider(height: 24),
                    ConfirmationViewRowWidget(
                      'They receive',
                      widget.quote.amountOut.formatted,
                      emphasize: true,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Quote valid for ${_remaining.inSeconds}s',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                errorMessage,
                textAlign: TextAlign.center,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const Spacer(),
            FilledButton(
              onPressed: isLoading
                  ? null
                  : () => ref
                        .read(transferControllerProvider.notifier)
                        .submit(widget.quote.quoteId),
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(errorMessage != null ? 'Retry' : 'Confirm and send'),
            ),
          ],
        ),
      ),
    );
  }
}
