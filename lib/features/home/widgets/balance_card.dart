import 'package:expense_tracker/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  final double balance;

  const BalanceCard({
    super.key,
    required this.balance,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: appColors.getCardBackground(context),
        borderRadius: BorderRadius.circular(24),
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
          Text(
            'Total Balance',
            style: TextStyle(
              fontSize: 16,
              color: appColors.getTextSecondary(context),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "₹${balance.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: appColors.getTextPrimary(context),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "This Month",
            style: TextStyle(
              fontSize: 16,
              color: appColors.getTextSecondary(context),
            ),
          )
        ],
      ),
    );
  }
}
