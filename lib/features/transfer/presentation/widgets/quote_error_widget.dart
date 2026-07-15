import 'package:bmoni_app/core/error/failures.dart';
import 'package:flutter/material.dart';

class QuoteErrorWidget extends StatelessWidget {
  final Failure failure;
  const QuoteErrorWidget({super.key, required this.failure});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.error_outline,
            color: Theme.of(context).colorScheme.error,
            size: 40,
          ),
          const SizedBox(height: 8),
          Text(failure.message, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
