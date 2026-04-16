import 'package:flutter/material.dart';

class SummaryScreen extends StatelessWidget {
  final double usdAmount;
  final double cadAmount;
  final double exchangeRate;

  const SummaryScreen({
    super.key,
    required this.usdAmount,
    required this.cadAmount,
    required this.exchangeRate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversion Summary'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 30),

            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      'USD: \$${usdAmount.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'CAD: \$${cadAmount.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Exchange Rate: 1 USD = ${exchangeRate.toStringAsFixed(2)} CAD',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Back to Input Screen'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
