import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../services/expense_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Expense>> _expensesFuture;

  @override
  void initState() {
    super.initState();
    _expensesFuture = ExpenseService.instance.getAllExpenses();
  }

  double _calculateTotal(List<Expense> expenses) {
    return expenses.fold(0.0, (sum, e) => sum + e.amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مصروفاتي'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Expense>>(
        future: _expensesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('خطأ: ${snapshot.error}'));
          }
          final expenses = snapshot.data ?? [];
          final total = _calculateTotal(expenses);
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Card(
                  elevation: 4,
                  child: ListTile(
                    title: const Text('إجمالي المصروفات'),
                    trailing: Text('${total.toStringAsFixed(2)} ر.س'),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: expenses.isEmpty
                      ? const Center(child: Text('لا توجد مصروفات'))
                      : ListView.builder(
                          itemCount: expenses.length,
                          itemBuilder: (context, index) {
                            final e = expenses[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              child: ListTile(
                                title: Text(e.name),
                                subtitle: Text(e.category),
                                trailing: Text('${e.amount.toStringAsFixed(2)} ر.س'),
                                leading: Text(
                                  '${e.date.day}/${e.date.month}/${e.date.year}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // navigation to add expense page not implemented
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
