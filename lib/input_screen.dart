import 'package:flutter/material.dart';
import 'expense_model.dart';

class InputScreen extends StatefulWidget {
  @override
  _InputScreenState createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _incomeController = TextEditingController();
  final _rentController = TextEditingController();
  final _foodController = TextEditingController();
  final _transportController = TextEditingController();
  final _otherController = TextEditingController();

  @override
  void dispose() {
    _incomeController.dispose();
    _rentController.dispose();
    _foodController.dispose();
    _transportController.dispose();
    _otherController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final expenseData = ExpenseData(
        income: double.parse(_incomeController.text),
        rent: double.parse(_rentController.text),
        food: double.parse(_foodController.text),
        transport: double.parse(_transportController.text),
        other: double.parse(_otherController.text),
      );
      Navigator.pushNamed(context, '/result', arguments: expenseData);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Budget Form")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _incomeController,
                decoration: const InputDecoration(labelText: 'Monthly Income'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter monthly income';
                  }
                  final income = double.tryParse(value);
                  if (income == null || income <= 0) {
                    return 'Monthly income must be a positive number';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _rentController,
                decoration: const InputDecoration(labelText: 'Rent/EMI'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter rent/EMI';
                  }
                  final rent = double.tryParse(value);
                  if (rent == null || rent < 0) {
                    return 'Rent/EMI must be a non-negative number';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _foodController,
                decoration: const InputDecoration(labelText: 'Food Expenses'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter food expenses';
                  }
                  final food = double.tryParse(value);
                  if (food == null || food < 0) {
                    return 'Food expenses must be a non-negative number';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _transportController,
                decoration: const InputDecoration(labelText: 'Transport Expenses'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter transport expenses';
                  }
                  final transport = double.tryParse(value);
                  if (transport == null || transport < 0) {
                    return 'Transport expenses must be a non-negative number';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _otherController,
                decoration: const InputDecoration(labelText: 'Other Expenses'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter other expenses';
                  }
                  final other = double.tryParse(value);
                  if (other == null || other < 0) {
                    return 'Other expenses must be a non-negative number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Calculate Balance'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
