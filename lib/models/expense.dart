import 'package:equatable/equatable.dart';

class Expense extends Equatable {
  final int? id;
  final String name;
  final String category;
  final double amount;
  final DateTime date;
  final String? notes;
  final DateTime createdAt;

  const Expense({
    this.id,
    required this.name,
    required this.category,
    required this.amount,
    required this.date,
    this.notes,
    required this.createdAt,
  });

  Expense copyWith({
    int? id,
    String? name,
    String? category,
    double? amount,
    DateTime? date,
    String? notes,
    DateTime? createdAt,
  }) {
    return Expense(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'amount': amount,
      'date': date.millisecondsSinceEpoch,
      'notes': notes,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'] as int?,
      name: map['name'] as String,
      category: map['category'] as String,
      amount: (map['amount'] as num).toDouble(),
      date: DateTime.fromMillisecondsSinceEpoch(map['date'] as int),
      notes: map['notes'] as String?,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
    );
  }

  @override
  List<Object?> get props => [id, name, category, amount, date, notes, createdAt];

  @override
  String toString() => 'Expense(id: $id, name: $name, category: $category, amount: $amount, date: $date)';}

class ExpenseCategory {
  static const List<String> all = [
    'طعام ومشروبات',
    'مواصلات',
    'تسوق',
    'فواتير',
    'ترفيه',
    'صحة',
    'تعليم',
    'أخرى',
  ];

  static const Map<String, String> icons = {
    'طعام ومشروبات': '🍽️',
    'مواصلات': '🚌',
    'تسوق': '🛍️',
    'فواتير': '📄',
    'ترفيه': '🎮',
    'صحة': '🏥',
    'تعليم': '📚',
    'أخرى': '📦',
  };

  static String getIcon(String category) => icons[category] ?? '📦';
}
