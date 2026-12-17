import 'package:expense_tracker/data/local/db_helper.dart';
import 'package:expense_tracker/data/models/transaction_model.dart';
import 'package:flutter/material.dart';

class TransactionProvider extends ChangeNotifier {
  List<TransactionModel> _transactions = [];
  double _monthlyBudget = 0.0;

  List<TransactionModel> get transactions => _transactions;
  double get monthlyBudget => _monthlyBudget;

  // Load everything from DB
  Future<void> loadData() async {
    await loadTransactions();
    await loadBudget();
  }

  Future<void> loadTransactions() async {
    _transactions = await DBHelper.instance.getAllTransactions();
    notifyListeners();
  }

  Future<void> loadBudget() async {
    _monthlyBudget = await DBHelper.instance.getBudget();
    notifyListeners();
  }

  // Budget
  Future<void> setBudget(double amount) async {
    await DBHelper.instance.setBudget(amount);
    _monthlyBudget = amount;
    notifyListeners();
  }

  // Add transaction
  Future<void> addTransaction(TransactionModel transaction) async {
    await DBHelper.instance.insertTransaction(transaction);
    await loadTransactions();
  }

  // delete
  Future<void> deleteTransaction(int id) async {
    await DBHelper.instance.deleteTransaction(id);
    await loadTransactions();
  }

  // update
  Future<void> updateTransaction(TransactionModel transaction) async {
    await DBHelper.instance.updateTransaction(transaction);
    await loadTransactions();
  }
}