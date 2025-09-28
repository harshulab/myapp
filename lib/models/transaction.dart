enum TransactionType { sent, received }
enum TransactionStatus { completed, pending, failed }

class Transaction {
  final String title;
  final String recipient;
  final DateTime date;
  final double amount;
  final bool isCredit;
  final TransactionType type;
  final TransactionStatus status;

  Transaction({
    required this.title,
    required this.recipient,
    required this.date,
    required this.amount,
    required this.isCredit,
    required this.type,
    required this.status,
  });
}
