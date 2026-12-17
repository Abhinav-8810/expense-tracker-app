import 'package:expense_tracker/core/theme/app_colors.dart';
import 'package:expense_tracker/features/home/widgets/balance_card.dart';
import 'package:expense_tracker/features/home/widgets/income_expense_card.dart';
import 'package:expense_tracker/features/home/widgets/transaction_title.dart';
import 'package:expense_tracker/features/transactions/pages/transaction_details_page.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/providers/transaction_provider.dart';
import 'package:provider/provider.dart';
import 'package:expense_tracker/features/transactions/pages/transaction_page.dart';

import '../widgets/budget_card.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context);

    double totalIncome = provider.transactions
        .where((t) => !t.isExpense)
        .fold(0.0, (sum, item) => sum + item.amount);

    double totalExpense = provider.transactions
        .where((t) => t.isExpense)
        .fold(0.0, (sum, item) => sum + item.amount);

    double balance = provider.monthlyBudget + totalIncome - totalExpense;

    // Current Month Spending
    DateTime now = DateTime.now();
    double monthlySpent = provider.transactions
        .where((t) => t.isExpense && t.date.month == now.month && t.date.year == now.year)
        .fold(0.0, (sum, item) => sum + item.amount);

    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(
              top: 60,
              left: 25,
              right: 25,
              bottom: 40,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF6C63FF),
                  Color(0xFF8E97FD),
                ],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Hello, There! 👋",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Welcome Back",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    )
                  ],
                ),

              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Transform.translate(
              offset: const Offset(0, -30),
              child: Column(
                children: [
                  BalanceCard(
                    balance: balance,
                  ),
                  const SizedBox(height: 20),

                  IncomeExpenseCard(
                    income: totalIncome,
                    expense: totalExpense,
                  ),

                  const SizedBox(height: 20),

                  BudgetCard(
                    spent: monthlySpent,
                    budget: provider.monthlyBudget,
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Recent Transactions",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: appColors.getTextPrimary(context),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const TransactionPage(),
                            ),
                          );
                        },
                        child: Text(
                          "See All",
                          style: TextStyle(
                            color: appColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  provider.transactions.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            "No Transactions Yet",
                            style: TextStyle(
                              fontSize: 16,
                              color: appColors.getTextSecondary(context),
                            ),
                          ),
                        )
                      : Column(
                          children: provider.transactions
                              .take(5)
                              .map(
                                (transaction) => GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            TransactionDetailsPage(
                                                transaction: transaction),
                                      ),
                                    );
                                  },
                                  child: TransactionTile(
                                    title: transaction.title,
                                    category: transaction.category,
                                    amount: transaction.amount,
                                    isExpense: transaction.isExpense,
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                  const SizedBox(height: 100), // Space for FAB
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
