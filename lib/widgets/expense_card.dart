import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartexpensemanager/controller/expense_controller.dart';
import 'package:smartexpensemanager/view/add_edit_expense_page.dart';
import '../../models/expense.dart';



class ExpenseCard extends StatelessWidget {
final Expense expense;
final int index;
const ExpenseCard({Key? key, required this.expense, required this.index}) : super(key: key);


@override
Widget build(BuildContext context) {
final ctrl = Get.find<ExpenseController>();
return Card(
margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
child: ListTile(
leading: CircleAvatar(child: Text(expense.category[0])),
title: Text(expense.note),
subtitle: Text('${expense.category} • ${expense.date.toLocal().toString().split(' ')[0]}'),
trailing: Row(mainAxisSize: MainAxisSize.min, children: [
Text('₹${expense.amount.toStringAsFixed(2)}'),
IconButton(icon: const Icon(Icons.edit), onPressed: () => Get.to(() => AddEditExpensePage(index: index))),
IconButton(icon: const Icon(Icons.delete), onPressed: () => ctrl.deleteExpense(index)),
]),
),
);
}
}