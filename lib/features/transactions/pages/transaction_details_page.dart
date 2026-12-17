import 'package:expense_tracker/core/theme/app_colors.dart';
import 'package:expense_tracker/data/models/transaction_model.dart';
import 'package:expense_tracker/features/add_transaction/pages/add_transaction_page.dart';
import 'package:expense_tracker/providers/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class TransactionDetailsPage extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionDetailsPage({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: appColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Transaction Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddTransactionPage(transaction: transaction),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: appColors.getCardBackground(context),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha((0.05 * 255).toInt()),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: transaction.isExpense
                        ? appColors.expense.withAlpha((0.1 * 255).toInt())
                        : appColors.income.withAlpha((0.1 * 255).toInt()),
                    child: Icon(
                      transaction.isExpense ? Icons.restaurant : Icons.attach_money,
                      color: transaction.isExpense ? appColors.expense : appColors.income,
                      size: 35,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    transaction.title,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: appColors.getTextPrimary(context),
                    ),
                  ),
                  Text(
                    transaction.category,
                    style: TextStyle(
                      fontSize: 16,
                      color: appColors.getTextSecondary(context),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "${transaction.isExpense ? "-" : "+"}₹${transaction.amount.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: transaction.isExpense ? appColors.expense : appColors.income,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Divider(color: Theme.of(context).dividerColor),
                  const SizedBox(height: 20),
                  _buildDetailRow(context, "Date", DateFormat('dd MMM yyyy').format(transaction.date)),
                  _buildDetailRow(context, "Time", DateFormat('hh:mm a').format(transaction.date)),
                  _buildDetailRow(context, "Type", transaction.isExpense ? "Expense" : "Income"),
                  _buildDetailRow(context, "Category", transaction.category),
                  if (transaction.note != null && transaction.note!.isNotEmpty)
                    _buildDetailRow(context, "Note", transaction.note!),
                ],
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _showDeleteDialog(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Delete Transaction",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: appColors.getTextSecondary(context),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: appColors.getTextPrimary(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: appColors.getCardBackground(context),
        title: Text("Delete Transaction", style: TextStyle(color: appColors.getTextPrimary(context))),
        content: Text("Are you sure you want to delete this transaction?", style: TextStyle(color: appColors.getTextSecondary(context))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Provider.of<TransactionProvider>(context, listen: false)
                  .deleteTransaction(transaction.id!);
              Navigator.pop(ctx); // Close dialog
              Navigator.pop(context); // Go back to previous screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Transaction deleted successfully")),
              );
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
