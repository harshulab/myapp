import 'package:flutter/material.dart';
import 'package:myapp/models/scheme.dart';

class BalanceCard extends StatelessWidget {
  final double totalBalance;
  final List<Scheme> schemes;

  const BalanceCard({super.key, required this.totalBalance, required this.schemes});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Total Balance',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '₹${totalBalance.toStringAsFixed(2)}',
              style: textTheme.displayLarge?.copyWith(color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(height: 16),
            ...schemes.map((scheme) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: scheme.color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(scheme.name, style: textTheme.bodyMedium),
                      const Spacer(),
                      Text('₹${scheme.balance.toStringAsFixed(2)}', style: textTheme.bodyMedium),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
