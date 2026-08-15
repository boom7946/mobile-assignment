import 'package:flutter/material.dart';

class ErrorView extends StatelessWidget {
  final String? message;
  final VoidCallback onRetry;

  const ErrorView({super.key, this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Something went wrong',
              style: TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 16),
            InkWell(onTap: onRetry, child: const Text('Try Again', style: TextStyle(color: Colors.deepPurple),)),
          ],
        ),
      ),
    );
  }
}
