import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:myapp/models/transaction.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  // Sample data - replace with actual data from a data source
  static final List<Transaction> _transactions = [
    Transaction(
      recipient: 'Reliance Fresh',
      date: DateTime.now().subtract(const Duration(hours: 2)),
      amount: 250.50,
      type: TransactionType.sent,
      status: TransactionStatus.completed,
    ),
    Transaction(
      recipient: 'DBT Credit - PM Kisan',
      date: DateTime.now().subtract(const Duration(days: 1)),
      amount: 2000.00,
      type: TransactionType.received,
      status: TransactionStatus.completed,
    ),
    Transaction(
      recipient: 'Local Kirana Store',
      date: DateTime.now().subtract(const Duration(days: 1, hours: 5)),
      amount: 75.00,
      type: TransactionType.sent,
      status: TransactionStatus.completed,
    ),
    Transaction(
      recipient: 'Electricity Bill',
      date: DateTime.now().subtract(const Duration(days: 3)),
      amount: 850.00,
      type: TransactionType.sent,
      status: TransactionStatus.pending,
    ),
    Transaction(
      recipient: 'Subsidy - LPG Cylinder',
      date: DateTime.now().subtract(const Duration(days: 4)),
      amount: 175.25,
      type: TransactionType.received,
      status: TransactionStatus.completed,
    ),
    Transaction(
      recipient: 'Ration Shop',
      date: DateTime.now().subtract(const Duration(days: 4, hours: 3)),
      amount: 1500.00,
      type: TransactionType.sent,
      status: TransactionStatus.failed,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final groupedTransactions = _groupTransactionsByDate(_transactions);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: ListView.builder(
        itemCount: groupedTransactions.length,
        itemBuilder: (context, index) {
          final date = groupedTransactions.keys.elementAt(index);
          final transactions = groupedTransactions[date]!;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                child: Text(
                  _formatDateHeader(date),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface.withAlpha(178),
                      ),
                ),
              ),
              ...transactions.map((tx) => _buildTransactionTile(context, tx)),
            ],
          );
        },
      ),
    );
  }

  Map<DateTime, List<Transaction>> _groupTransactionsByDate(List<Transaction> transactions) {
    final Map<DateTime, List<Transaction>> grouped = {};
    for (final tx in transactions) {
      final dateKey = DateTime(tx.date.year, tx.date.month, tx.date.day);
      if (grouped[dateKey] == null) {
        grouped[dateKey] = [];
      }
      grouped[dateKey]!.add(tx);
    }
    return grouped;
  }

  String _formatDateHeader(DateTime date) {
    final now = DateTime.now();
    if (date.year == now.year && date.month == now.month && date.day == now.day) {
      return 'Today';
    }
    if (date.year == now.year && date.month == now.month && date.day == now.day - 1) {
      return 'Yesterday';
    }
    return DateFormat.yMMMd().format(date);
  }

  Widget _buildTransactionTile(BuildContext context, Transaction transaction) {
    final isSent = transaction.type == TransactionType.sent;
    final Color amountColor = isSent ? Colors.red.shade600 : Colors.green.shade600;
    final IconData icon = isSent ? Icons.arrow_upward : Icons.arrow_downward;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: amountColor.withAlpha(26),
          child: Icon(icon, color: amountColor),
        ),
        title: Text(
          transaction.recipient,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${DateFormat.jm().format(transaction.date)} - ${_getStatusText(transaction.status)}',
        ),
        trailing: Text(
          '${isSent ? '-' : '+'} ₹${transaction.amount.toStringAsFixed(2)}',
          style: GoogleFonts.lato(
            fontWeight: FontWeight.bold,
            color: amountColor,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  String _getStatusText(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.completed:
        return 'Completed';
      case TransactionStatus.pending:
        return 'Pending';
      case TransactionStatus.failed:
        return 'Failed';
    }
  }
}
