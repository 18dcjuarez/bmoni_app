import 'package:flutter/material.dart';

class FailWidget extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final VoidCallback onRequote;

  const FailWidget({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
    required this.onRequote,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 56),
              const SizedBox(height: 16),
              Text(message, textAlign: TextAlign.center),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: onRequote,
                child: const Text('Get a new quote'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
