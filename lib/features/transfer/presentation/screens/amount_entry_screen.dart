import 'package:bmoni_app/core/error/failures.dart';
import 'package:bmoni_app/features/transfer/domain/entities/quote.dart';
import 'package:bmoni_app/features/transfer/presentation/providers/quote_controller.dart';
import 'package:bmoni_app/features/transfer/presentation/widgets/quote_error_widget.dart';
import 'package:bmoni_app/features/transfer/presentation/widgets/quote_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AmountEntryScreen extends ConsumerStatefulWidget {
  const AmountEntryScreen({super.key});

  @override
  ConsumerState<AmountEntryScreen> createState() => _AmountEntryScreenState();
}

class _AmountEntryScreenState extends ConsumerState<AmountEntryScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<Quote?>>(quoteControllerProvider, (prev, next) {
      if (next is AsyncData<Quote?> && next.value == null) {
        _controller.clear();
      }
    });
    final quoteState = ref.watch(quoteControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Send money to the US')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Amount to send',
                prefixText: '\$ ',
                suffixText: 'MXN',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) =>
                  ref.read(quoteControllerProvider.notifier).onAmountChanged(v),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: quoteState.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => QuoteErrorWidget(
                  failure: e is Failure ? e : const ServerFailure(),
                ),
                data: (quote) => quote == null
                    ? Center(
                        child: Text(
                          'Enter an amount to see the live quote.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      )
                    : QuoteViewWidget(quote: quote),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
