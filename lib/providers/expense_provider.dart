import 'package:flutter/foundation.dart';
import '../models/expense.dart';
import '../services/firebase_service.dart';

class ExpenseProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  
  List<Expense> _expenses = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  String _sortBy = 'date'; // 'date' or 'amount'
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Expense> get expenses => _getFilteredAndSortedExpenses();
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  String get sortBy => _sortBy;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Categories list
  final List<String> categories = [
    'All',
    'Food',
    'Transport',
    'Entertainment',
    'Shopping',
    'Bills',
    'Other',
  ];

  // Initialize and listen to Firebase stream
  void initializeExpenses() {
    _firebaseService.getExpensesStream().listen(
      (expenses) {
        _expenses = expenses;
        _error = null;
        notifyListeners();
      },
      onError: (error) {
        _error = error.toString();
        notifyListeners();
      },
    );
  }

  // Calculate total expense
  double get totalExpense {
    return expenses.fold(0, (sum, expense) => sum + expense.amount);
  }

  // Calculate category-wise total
  Map<String, double> getCategoryTotals() {
    Map<String, double> totals = {};
    for (var expense in _expenses) {
      totals[expense.category] =
          (totals[expense.category] ?? 0) + expense.amount;
    }
    return totals;
  }

  // Set category filter
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // Set search query
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Set sort option
  void setSortBy(String sortOption) {
    _sortBy = sortOption;
    notifyListeners();
  }

  // Get filtered and sorted expenses
  List<Expense> _getFilteredAndSortedExpenses() {
    List<Expense> filtered = _expenses;

    // Filter by category
    if (_selectedCategory != 'All') {
      filtered = filtered
          .where((expense) => expense.category == _selectedCategory)
          .toList();
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((expense) =>
              expense.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    // Sort expenses
    if (_sortBy == 'date') {
      filtered.sort((a, b) => b.date.compareTo(a.date));
    } else if (_sortBy == 'amount') {
      filtered.sort((a, b) => b.amount.compareTo(a.amount));
    }

    return filtered;
  }

  // Add expense
  Future<void> addExpense(Expense expense) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _firebaseService.addExpense(expense);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // Update expense
  Future<void> updateExpense(String expenseId, Expense expense) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _firebaseService.updateExpense(expenseId, expense);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // Delete expense
  Future<void> deleteExpense(String expenseId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _firebaseService.deleteExpense(expenseId);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }
}
