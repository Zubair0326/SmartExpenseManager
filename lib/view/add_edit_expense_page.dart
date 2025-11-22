import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartexpensemanager/controller/expense_controller.dart';

class AddEditExpensePage extends StatefulWidget {
  final int? index; // null means add
  const AddEditExpensePage({Key? key, this.index}) : super(key: key);

  @override
  State<AddEditExpensePage> createState() => _AddEditExpensePageState();
}

class _AddEditExpensePageState extends State<AddEditExpensePage> {
  final _amountCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  DateTime _date = DateTime.now();

  @override
  void initState() {
    super.initState();
    if (widget.index != null) {
      final ctrl = Get.find<ExpenseController>();
      final e = ctrl.expenses[widget.index!];
      _amountCtrl.text = e.amount.toString();
      _noteCtrl.text = e.note;
      _categoryCtrl.text = e.category;
      _date = e.date;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<ExpenseController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.index == null ? 'Add Expense' : 'Edit Expense'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount'),
            ),
            TextField(
              controller: _noteCtrl,
              decoration:
                  const InputDecoration(labelText: 'Note (eg. Zomato order)'),
            ),
            TextField(
              controller: _categoryCtrl,
              decoration:
                  const InputDecoration(labelText: 'Category (optional)'),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('Date: ${_date.toLocal().toString().split(' ')[0]}'),
                const Spacer(),
                TextButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _date,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) setState(() => _date = picked);
                  },
                  child: const Text('Pick'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final amt = double.tryParse(_amountCtrl.text) ?? 0.0;
                final note = _noteCtrl.text.trim();
                final cat = _categoryCtrl.text.trim().isEmpty
                    ? null
                    : _categoryCtrl.text.trim();

                if (amt <= 0 || note.isEmpty) {
                  Get.snackbar('Error', 'Enter valid amount and note');
                  return;
                }

                if (widget.index == null) {
                  await ctrl.addExpense(amt, note, category: cat, date: _date);
                } else {
                  await ctrl.editExpense(widget.index!, amt, note,
                      category: cat, date: _date);
                }

                Get.back();
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
