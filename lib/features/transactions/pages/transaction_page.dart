import 'package:expense_tracker/core/theme/app_colors.dart';
import 'package:expense_tracker/features/transactions/pages/transaction_details_page.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/providers/transaction_provider.dart';
import 'package:provider/provider.dart';
import 'package:expense_tracker/features/home/widgets/transaction_title.dart';
import 'package:intl/intl.dart';
import 'package:expense_tracker/data/models/transaction_model.dart';

class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  String selectedFilter = "All";
  String searchQuery = "";
  String sortBy = "Date"; // "Date", "Category", "Amount"

  void _showSortMenu() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Sort Transactions",
                style: TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold,
                  color: appColors.getTextPrimary(context),
                ),
              ),
              const SizedBox(height: 20),
              _buildSortOption("Date", Icons.calendar_today),
              _buildSortOption("Category", Icons.category_outlined),
              _buildSortOption("Amount", Icons.payments_outlined),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSortOption(String value, IconData icon) {
    bool isSelected = sortBy == value;
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return ListTile(
      leading: Icon(icon, color: isSelected ? appColors.primary : Colors.grey),
      title: Text(
        value,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? appColors.primary : (isDark ? Colors.white : Colors.black87),
        ),
      ),
      trailing: isSelected ? Icon(Icons.check_circle, color: appColors.primary) : null,
      onTap: () {
        setState(() => sortBy = value);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context);

    // Filter transactions
    List<TransactionModel> filteredTransactions = provider.transactions.where((t) {
      final matchesSearch = t.title.toLowerCase().contains(searchQuery.toLowerCase());
      if (selectedFilter == "All") return matchesSearch;
      if (selectedFilter == "Income") return matchesSearch && !t.isExpense;
      if (selectedFilter == "Expense") return matchesSearch && t.isExpense;
      return matchesSearch;
    }).toList();

    // Sorting and Grouping logic
    Map<String, List<TransactionModel>> groupedTransactions = {};
    List<String> sortedGroupKeys = [];

    if (sortBy == "Amount") {
      filteredTransactions.sort((a, b) => b.amount.compareTo(a.amount));
      groupedTransactions["Highest to Lowest"] = filteredTransactions;
      sortedGroupKeys = ["Highest to Lowest"];
    } else if (sortBy == "Category") {
      filteredTransactions.sort((a, b) => a.category.compareTo(b.category));
      for (var t in filteredTransactions) {
        if (groupedTransactions[t.category] == null) {
          groupedTransactions[t.category] = [];
        }
        groupedTransactions[t.category]!.add(t);
      }
      sortedGroupKeys = groupedTransactions.keys.toList();
    } else {
      // Default: Date
      for (var t in filteredTransactions) {
        String dateKey = DateFormat('dd MMM yyyy').format(t.date);
        if (groupedTransactions[dateKey] == null) {
          groupedTransactions[dateKey] = [];
        }
        groupedTransactions[dateKey]!.add(t);
      }
      sortedGroupKeys = groupedTransactions.keys.toList();
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: appColors.primary,
        elevation: 0,
        title: const Text(
          "Transactions",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.filter_list, color: Colors.white, size: 20),
            ),
            onPressed: _showSortMenu,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Column(
              children: [
                // Search Bar
                TextField(
                  onChanged: (val) => setState(() => searchQuery = val),
                  style: TextStyle(color: appColors.getTextPrimary(context)),
                  decoration: InputDecoration(
                    hintText: "Search transactions...",
                    hintStyle: TextStyle(color: appColors.getTextSecondary(context).withAlpha(150)),
                    prefixIcon: Icon(Icons.search, color: appColors.getTextSecondary(context)),
                    filled: true,
                    fillColor: appColors.getCardBackground(context),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
                const SizedBox(height: 15),
                // Filter Chips
                Row(
                  children: [
                    _buildFilterChip("All"),
                    const SizedBox(width: 10),
                    _buildFilterChip("Income"),
                    const SizedBox(width: 10),
                    _buildFilterChip("Expense"),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredTransactions.isEmpty
                ? Center(child: Text("No Transactions Found", style: TextStyle(color: appColors.getTextSecondary(context))))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: sortedGroupKeys.length,
                    itemBuilder: (context, index) {
                      String groupKey = sortedGroupKeys[index];
                      List<TransactionModel> transactions = groupedTransactions[groupKey]!;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            child: Text(
                              groupKey,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: appColors.getTextSecondary(context),
                                fontSize: 14,
                              ),
                            ),
                          ),
                          ...transactions.map((t) => GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => TransactionDetailsPage(transaction: t),
                                    ),
                                  );
                                },
                                child: TransactionTile(
                                  title: t.title,
                                  category: t.category,
                                  amount: t.amount,
                                  isExpense: t.isExpense,
                                ),
                              )),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    bool isSelected = selectedFilter == label;
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () => setState(() => selectedFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? appColors.primary : appColors.getCardBackground(context),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? appColors.primary : (isDark ? Colors.white10 : Colors.grey.shade200)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : appColors.getTextSecondary(context),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
