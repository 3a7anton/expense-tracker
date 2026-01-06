import 'package:cloud_firestore/cloud_firestore.dart';

class Expense {
  final String? id;
  final String name;
  final double amount;
  final DateTime date;
  final String category;
  final String description;
  final DateTime createdAt;

  Expense({
    this.id,
    required this.name,
    required this.amount,
    required this.date,
    required this.category,
    this.description = '',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Convert Expense to Map for Firebase
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'amount': amount,
      'date': Timestamp.fromDate(date),
      'category': category,
      'description': description,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Create Expense from Firebase document
  factory Expense.fromMap(Map<String, dynamic> map, String documentId) {
    return Expense(
      id: documentId,
      name: map['name'] ?? '',
      amount: (map['amount'] ?? 0).toDouble(),
      date: (map['date'] as Timestamp).toDate(),
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  // Create a copy with modified fields
  Expense copyWith({
    String? id,
    String? name,
    double? amount,
    DateTime? date,
    String? category,
    String? description,
    DateTime? createdAt,
  }) {
    return Expense(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
