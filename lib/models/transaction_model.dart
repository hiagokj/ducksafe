class TransactionModel {
  final int? id;
  final String title;
  final double value;
  final String type;
  final String category;
  final String date;

  TransactionModel({
    this.id,
    required this.title,
    required this.value,
    required this.type,
    required this.category,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'value': value,
      'type': type,
      'category': category,
      'date': date,
    };
  }

  factory TransactionModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return TransactionModel(
      id: map['id'],
      title: map['title'] ?? '',
      value: (map['value'] as num).toDouble(),
      type: map['type'] ?? '',
      category: map['category'] ?? '',
      date: map['date'] ?? '',
    );
  }

  TransactionModel copyWith({
    int? id,
    String? title,
    double? value,
    String? type,
    String? category,
    String? date,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      title: title ?? this.title,
      value: value ?? this.value,
      type: type ?? this.type,
      category: category ?? this.category,
      date: date ?? this.date,
    );
  }
}