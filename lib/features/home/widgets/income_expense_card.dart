import 'package:expense_tracker/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class IncomeExpenseCard extends StatelessWidget {
  final double income;
  final double expense;

  const IncomeExpenseCard({
    super.key,
    required this.income,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: appColors.getCardBackground(context),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(20),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: appColors.income.withAlpha(50),
                      child: const Icon(
                        Icons.arrow_upward,
                        color: appColors.income,
                        size: 20,
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  "Income",
                  style: TextStyle(
                    fontSize: 16,
                    color: appColors.getTextSecondary(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "₹${income.toStringAsFixed(1)}",
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: appColors.income,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: appColors.getCardBackground(context),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(20),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: appColors.expense.withAlpha(50),
                      child: const Icon(
                        Icons.arrow_downward,
                        color: appColors.expense,
                        size: 20,
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  "Expense",
                  style: TextStyle(
                    fontSize: 16,
                    color: appColors.getTextSecondary(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "₹${expense.toStringAsFixed(1)}",
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: appColors.expense,
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
