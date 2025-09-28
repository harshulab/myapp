import 'package:flutter/material.dart';
import 'package:myapp/models/scheme.dart';
import 'package:myapp/models/transaction.dart';
import 'package:myapp/theme/colors.dart';
import 'package:myapp/widgets/balance_card.dart';
import 'package:myapp/widgets/transaction_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Scheme> schemes = [
      Scheme(name: 'Janani Suraksha Yojana', balance: 12500.00, color: classicBluePrimary),
      Scheme(name: 'PM Matru Vandana Yojana', balance: 8000.00, color: classicBlueMediumDark),
    ];

    final List<Transaction> transactions = [
      Transaction(
          title: 'Weekly Dispersal',
          date: DateTime.now().subtract(const Duration(days: 1)),
          amount: 500.00,
          isCredit: true,
          recipient: 'Self',
          status: TransactionStatus.completed,
          type: TransactionType.received),
      Transaction(
          title: 'Medicine Purchase',
          date: DateTime.now().subtract(const Duration(days: 2)),
          amount: 80.00,
          isCredit: false,
          recipient: 'Pharmacy',
          status: TransactionStatus.completed,
          type: TransactionType.sent),
      Transaction(
          title: 'Hospital Visit',
          date: DateTime.now().subtract(const Duration(days: 4)),
          amount: 250.00,
          isCredit: false,
          recipient: 'Hospital',
          status: TransactionStatus.completed,
          type: TransactionType.sent),
    ];

    final double totalBalance = schemes.fold(0, (sum, item) => sum + item.balance);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Welfare Dashboard'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          BalanceCard(totalBalance: totalBalance, schemes: schemes),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              // TODO: Implement Scan & Pay functionality
            },
            icon: const Icon(Icons.qr_code_scanner),
            label: const Text('Scan & Pay'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              textStyle: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: 24),
          TransactionList(transactions: transactions),
        ],
      ),
    );
  }
}
