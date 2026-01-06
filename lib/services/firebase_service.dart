import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/expense.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'expenses';

  // Get expenses collection reference
  CollectionReference get _expensesCollection =>
      _firestore.collection(_collectionName);

  // Stream of all expenses
  Stream<List<Expense>> getExpensesStream() {
    return _expensesCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) =>
              Expense.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    });
  }

  // Add new expense
  Future<void> addExpense(Expense expense) async {
    try {
      await _expensesCollection.add(expense.toMap());
    } catch (e) {
      throw Exception('Failed to add expense: $e');
    }
  }

  // Update existing expense
  Future<void> updateExpense(String expenseId, Expense expense) async {
    try {
      await _expensesCollection.doc(expenseId).update(expense.toMap());
    } catch (e) {
      throw Exception('Failed to update expense: $e');
    }
  }

  // Delete expense
  Future<void> deleteExpense(String expenseId) async {
    try {
      await _expensesCollection.doc(expenseId).delete();
    } catch (e) {
      throw Exception('Failed to delete expense: $e');
    }
  }

  // Get expense by ID
  Future<Expense?> getExpenseById(String expenseId) async {
    try {
      DocumentSnapshot doc = await _expensesCollection.doc(expenseId).get();
      if (doc.exists) {
        return Expense.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get expense: $e');
    }
  }
}
