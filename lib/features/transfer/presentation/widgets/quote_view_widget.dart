import 'package:bmoni_app/features/transfer/domain/entities/quote.dart';
import 'package:bmoni_app/features/transfer/presentation/widgets/quote_view_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class QuoteViewWidget extends StatelessWidget {
  final Quote quote;
  const QuoteViewWidget({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                QuoteViewRowWidget(
                  label: 'They receive',
                  value: quote.amountOut.formatted,
                  emphasize: true,
                ),
                const Divider(height: 24),
                QuoteViewRowWidget(
                  label: 'Rate',
                  value: '1 MXN = ${quote.rate} USD',
                ),
                QuoteViewRowWidget(label: 'Fee', value: quote.fee.formatted),
                QuoteViewRowWidget(
                  label: 'Converted',
                  value: quote.netIn.formatted,
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
        FilledButton(
          onPressed: () => context.push('/confirm', extra: quote),
          child: const Text('Continue'),
        ),
      ],
    );
  }
}
