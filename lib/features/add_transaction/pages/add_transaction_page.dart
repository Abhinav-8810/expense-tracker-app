import 'package:expense_tracker/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/data/models/transaction_model.dart';
import 'package:expense_tracker/providers/transaction_provider.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class AddTransactionPage extends StatefulWidget {
  final TransactionModel? transaction;
  const AddTransactionPage({super.key, this.transaction});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  late TextEditingController amountController;
  late TextEditingController titleController;
  late TextEditingController noteController;

  late bool isExpense;
  late String selectedCategory;
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();
    final t = widget.transaction;
    amountController = TextEditingController(text: t?.amount.toString() ?? "");
    titleController = TextEditingController(text: t?.title ?? "");
    noteController = TextEditingController(text: t?.note ?? "");
    isExpense = t?.isExpense ?? true;
    selectedCategory = t?.category ?? "Food";
    selectedDate = t?.date ?? DateTime.now();
  }

  @override
  void dispose() {
    amountController.dispose();
    titleController.dispose();
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isEditing = widget.transaction != null;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: appColors.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          isEditing ? "Edit Transaction" : "Add Transaction",
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF0F172A) : Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Expense/Income Toggle
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white10 : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => isExpense = true),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  color: isExpense ? appColors.primary : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "Expense",
                                  style: TextStyle(
                                    color: isExpense ? Colors.white : (isDark ? Colors.white38 : Colors.grey),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => isExpense = false),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  color: !isExpense ? appColors.primary : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "Income",
                                  style: TextStyle(
                                    color: !isExpense ? Colors.white : (isDark ? Colors.white38 : Colors.grey),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),
                    _buildLabel("Title"),
                    _buildTextField(titleController, "Enter title", Icons.title),
                    const SizedBox(height: 20),
                    _buildLabel("Amount"),
                    _buildTextField(amountController, "₹ 0.00", Icons.currency_rupee, isNumber: true),
                    const SizedBox(height: 20),
                    _buildLabel("Category"),
                    _buildDropdown(),
                    const SizedBox(height: 20),
                    _buildLabel("Date"),
                    _buildDatePicker(),
                    const SizedBox(height: 20),
                    _buildLabel("Note (Optional)"),
                    _buildNoteField(),
                    const SizedBox(height: 40),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _saveTransaction,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 5,
                          shadowColor: appColors.primary.withAlpha((0.5 * 255).toInt()),
                        ),
                        child: Text(
                          isEditing ? "Update Transaction" : "Save Transaction",
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16, 
          fontWeight: FontWeight.bold,
          color: appColors.getTextPrimary(context),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint, IconData icon, {bool isNumber = false}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      style: TextStyle(color: appColors.getTextPrimary(context)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: appColors.getTextSecondary(context).withAlpha(100)),
        filled: true,
        fillColor: isDark ? Colors.white.withAlpha(5) : Colors.grey.shade50,
        prefixIcon: Icon(icon, color: appColors.primary, size: 22),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade200),
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withAlpha(5) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade200),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedCategory,
          isExpanded: true,
          dropdownColor: isDark ? const Color(0xFF1E293B) : Colors.white,
          style: TextStyle(color: appColors.getTextPrimary(context)),
          items: ["Food", "Travel", "Shopping", "Bills", "Salary", "Other"]
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (val) => setState(() => selectedCategory = val!),
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: selectedDate,
          firstDate: DateTime(2020),
          lastDate: DateTime.now(),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: isDark 
                    ? const ColorScheme.dark(primary: appColors.primary, onPrimary: Colors.white, surface: Color(0xFF1E293B))
                    : const ColorScheme.light(primary: appColors.primary),
              ),
              child: child!,
            );
          },
        );
        if (date != null) setState(() => selectedDate = date);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withAlpha(5) : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade200),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              DateFormat('dd MMM yyyy').format(selectedDate),
              style: TextStyle(color: appColors.getTextPrimary(context)),
            ),
            Icon(Icons.calendar_today, color: appColors.primary, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextField(
      controller: noteController,
      maxLines: 3,
      style: TextStyle(color: appColors.getTextPrimary(context)),
      decoration: InputDecoration(
        hintText: "Add note here...",
        hintStyle: TextStyle(color: appColors.getTextSecondary(context).withAlpha(100)),
        filled: true,
        fillColor: isDark ? Colors.white.withAlpha(5) : Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade200),
        ),
      ),
    );
  }

  void _saveTransaction() async {
    if (amountController.text.isEmpty || titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill required fields")));
      return;
    }

    final transaction = TransactionModel(
      id: widget.transaction?.id,
      title: titleController.text,
      amount: double.tryParse(amountController.text) ?? 0,
      category: selectedCategory,
      isExpense: isExpense,
      date: selectedDate,
      note: noteController.text,
    );

    final provider = Provider.of<TransactionProvider>(context, listen: false);
    if (widget.transaction != null) {
      await provider.updateTransaction(transaction);
    } else {
      await provider.addTransaction(transaction);
    }
    
    if (mounted) Navigator.pop(context);
  }
}
