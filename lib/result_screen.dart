import 'package:flutter/material.dart';
import 'expense_model.dart';

class ResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Receive ExpenseData object
    final expenseData = ModalRoute.of(context)!.settings.arguments as ExpenseData;
    final balance = expenseData.remainingBalance;
    final isPositive = balance >= 0.0;

    return Scaffold(
      appBar: AppBar(title: const Text("Expense Summary")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Card(
              child: ListTile(
                title: const Text('Monthly Income'),
                trailing: Text('\$${expenseData.income.toStringAsFixed(2)}'),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text('Rent/EMI'),
                trailing: Text('\$${expenseData.rent.toStringAsFixed(2)}'),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text('Food Expenses'),
                trailing: Text('\$${expenseData.food.toStringAsFixed(2)}'),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text('Transport Expenses'),
                trailing: Text('\$${expenseData.transport.toStringAsFixed(2)}'),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text('Other Expenses'),
                trailing: Text('\$${expenseData.other.toStringAsFixed(2)}'),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: isPositive ? Colors.green.shade100 : Colors.red.shade100,
              child: ListTile(
                title: const Text('Remaining Balance'),
                trailing: Text(
                  '\$${balance.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: isPositive ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: isPositive
                    ? const Text('Great job managing expenses!', style: TextStyle(color: Colors.green))
                    : const Text('You are overspending!', style: TextStyle(color: Colors.red)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
