
class TransactionModel {
  final int? id;
  final String title;
  final double amount;
  final String category;
  final bool isExpense;
  final DateTime date;
  final String? note;

  TransactionModel({
    this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.isExpense,
    required this.date,
    this.note,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category,
      'isExpense': isExpense ? 1 : 0,
      'date': date.toIso8601String(),
      'note': note,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      title: map['title'],
      amount: map['amount'],
      category: map['category'],
      isExpense: map['isExpense'] == 1,
      date: DateTime.parse(map['date']),
      note: map['note'],
    );
  }
}