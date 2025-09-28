enum TransactionType { sent, received }

enum TransactionStatus { completed, pending, failed }

class Transaction {
  final String recipient;
  final DateTime date;
  final double amount;
  final TransactionType type;
  final TransactionStatus status;

  Transaction({
    required this.recipient,
    required this.date,
    required this.amount,
    required this.type,
    required this.status,
  });
}
