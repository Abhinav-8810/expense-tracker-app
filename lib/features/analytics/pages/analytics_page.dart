import 'package:expense_tracker/core/theme/app_colors.dart';
import 'package:expense_tracker/data/models/transaction_model.dart';
import 'package:expense_tracker/features/home/widgets/transaction_title.dart';
import 'package:expense_tracker/features/transactions/pages/transaction_details_page.dart';
import 'package:expense_tracker/providers/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Daily totals for calendar markers
    Map<DateTime, double> dailyExpenses = {};
    for (var t in provider.transactions) {
      if (t.isExpense) {
        final date = DateTime(t.date.year, t.date.month, t.date.day);
        dailyExpenses[date] = (dailyExpenses[date] ?? 0) + t.amount;
      }
    }

    // Selected day transactions
    List<TransactionModel> selectedDayTransactions = provider.transactions.where((t) {
      return isSameDay(t.date, _selectedDay);
    }).toList();

    // Monthly data
    double totalIncome = 0;
    double totalExpense = 0;
    Map<String, double> categoryExpenses = {};

    for (var t in provider.transactions) {
      if (t.date.month == _focusedDay.month && t.date.year == _focusedDay.year) {
        if (t.isExpense) {
          totalExpense += t.amount;
          categoryExpenses[t.category] = (categoryExpenses[t.category] ?? 0) + t.amount;
        } else {
          totalIncome += t.amount;
        }
      }
    }

    // Pie Chart Data
    List<PieChartSectionData> pieSections = [];
    int colorIndex = 0;
    final List<Color> chartColors = [
      Colors.blueAccent, Colors.orangeAccent, Colors.purpleAccent,
      Colors.cyanAccent, Colors.pinkAccent, Colors.greenAccent,
    ];

    categoryExpenses.forEach((category, amount) {
      pieSections.add(
        PieChartSectionData(
          color: chartColors[colorIndex % chartColors.length],
          value: amount,
          title: '${(amount / totalExpense * 100).toStringAsFixed(0)}%',
          radius: 50,
          titleStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      );
      colorIndex++;
    });

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: appColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [appColors.primary, appColors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 100, 20, 20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          _buildSummaryCard(context, "Monthly Income", totalIncome, Icons.arrow_upward, appColors.income),
                          const SizedBox(width: 15),
                          _buildSummaryCard(context, "Monthly Expense", totalExpense, Icons.arrow_downward, Colors.redAccent),
                        ],
                      ),
                      const SizedBox(height: 25),
                      Text(
                        "${DateFormat('MMMM yyyy').format(_focusedDay)}",
                        style: const TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              title: const Text("Analytics", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              centerTitle: true,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Breakdown Section
                  if (totalExpense > 0) ...[
                    Text("Category Distribution", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: appColors.getTextPrimary(context))),
                    const SizedBox(height: 15),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: appColors.getCardBackground(context),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 10)],
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 140, height: 140, child: PieChart(PieChartData(sections: pieSections, centerSpaceRadius: 30))),
                          const SizedBox(width: 20),
                          Expanded(
                            child: ListView(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: categoryExpenses.keys.toList().asMap().entries.map((entry) {
                                return _buildLegendItem(entry.value, chartColors[entry.key % chartColors.length], isDark);
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],

                  // Enhanced Calendar Section
                  Text("Daily Expenses", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: appColors.getTextPrimary(context))),
                  const SizedBox(height: 15),
                  Container(
                    decoration: BoxDecoration(
                      color: appColors.getCardBackground(context),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 10)],
                    ),
                    child: TableCalendar(
                      firstDay: DateTime.utc(2020, 1, 1),
                      lastDay: DateTime.utc(2030, 12, 31),
                      focusedDay: _focusedDay,
                      calendarFormat: _calendarFormat,
                      rowHeight: 60,
                      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                      onDaySelected: (selectedDay, focusedDay) {
                        setState(() {
                          _selectedDay = selectedDay;
                          _focusedDay = focusedDay;
                        });
                      },
                      onFormatChanged: (format) => setState(() => _calendarFormat = format),
                      calendarBuilders: CalendarBuilders(
                        defaultBuilder: (context, day, focusedDay) {
                          final date = DateTime(day.year, day.month, day.day);
                          double? amount = dailyExpenses[date];
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('${day.day}', style: TextStyle(color: appColors.getTextPrimary(context), fontSize: 13)),
                                if (amount != null)
                                  FittedBox(child: Text('₹${amount.toInt()}', style: const TextStyle(fontSize: 8, color: Colors.redAccent, fontWeight: FontWeight.bold))),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Transactions Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(DateFormat('dd MMMM yyyy').format(_selectedDay!), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: appColors.getTextPrimary(context))),
                      Text("${selectedDayTransactions.length} items", style: TextStyle(color: appColors.getTextSecondary(context))),
                    ],
                  ),
                  const SizedBox(height: 15),
                  if (selectedDayTransactions.isEmpty)
                    const Center(child: Padding(padding: EdgeInsets.all(20), child: Text("No transactions recorded for this day")))
                  else
                    ...selectedDayTransactions.map((t) => GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => TransactionDetailsPage(transaction: t)));
                          },
                          child: TransactionTile(title: t.title, category: t.category, amount: t.amount, isExpense: t.isExpense),
                        )),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, String label, double amount, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(color: Colors.white.withAlpha(40), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withAlpha(50))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [Icon(icon, color: Colors.white, size: 16), const SizedBox(width: 8), Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12))]),
            const SizedBox(height: 8),
            FittedBox(child: Text("₹${amount.toStringAsFixed(0)}", style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String category, Color color, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Expanded(child: Text(category, style: TextStyle(fontSize: 11, color: isDark ? Colors.white70 : Colors.black87), overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}
