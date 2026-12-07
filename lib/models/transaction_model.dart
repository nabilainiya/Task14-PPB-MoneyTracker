class TransactionModel {
  final int? id;
  final String title;
  final String type;
  final String category;
  final double amount;
  final String date;
  final String? note;

  const TransactionModel({
    this.id,
    required this.title,
    required this.type,
    required this.category,
    required this.amount,
    required this.date,
    this.note,
  });

  // Convert object into Map for SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'category': category,
      'amount': amount,
      'date': date,
      'note': note,
    };
  }

  // Convert SQLite Map into object
  factory TransactionModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return TransactionModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      type: map['type'] as String,
      category: map['category'] as String,
      amount: (map['amount'] as num).toDouble(),
      date: map['date'] as String,
      note: map['note'] as String?,
    );
  }
}
