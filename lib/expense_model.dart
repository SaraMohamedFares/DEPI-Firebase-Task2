
class ExpenseModel{
  String? id;
  DateTime date;
  double amount;
  String note;
  String category;

  ExpenseModel({
    required this.id,
    required this.date,
    required this.amount,
    required this.category,
    required this.note,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'date': date.toIso8601String(),
      'amount': amount,
      'category': category,
      'note': note,
    };
  }

  // Create from Map
  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id'] ,
      date: DateTime.parse(map['date'].toString()),
      amount: (map['amount'] as num).toDouble(),
      category: map['category'] as String,
      note: map['note'] as String,
    );
  }

}



