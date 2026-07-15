import 'package:flutter/material.dart';

class ConfirmationViewRowWidget extends StatelessWidget {
  final String label;
  final String value;
  final bool emphasize;
  const ConfirmationViewRowWidget(
    this.label,
    this.value, {
    super.key,
    this.emphasize = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = emphasize
        ? Theme.of(context).textTheme.titleLarge
        : Theme.of(context).textTheme.bodyLarge;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: style),
        ],
      ),
    );
  }
}
