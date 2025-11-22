import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartexpensemanager/controller/expense_controller.dart';
import 'add_edit_expense_page.dart';
import 'reports_page.dart';
import '../widgets/expense_card.dart';


class HomePage extends StatelessWidget {
const HomePage({Key? key}) : super(key: key);


@override
Widget build(BuildContext context) {
final ctrl = Get.find<ExpenseController>();
return Scaffold(
appBar: AppBar(
title: const Text('SmartExpense'),
actions: [
IconButton(
icon: const Icon(Icons.picture_as_pdf),
onPressed: () => Get.to(() => ReportsPage()),
)
],
),
body: Obx(() {
if (ctrl.expenses.isEmpty) return const Center(child: Text('No expenses yet'));
return ListView.builder(
itemCount: ctrl.expenses.length,
itemBuilder: (context, index) {
final e = ctrl.expenses[index];
return ExpenseCard(expense: e, index: index);
},
);
}),
floatingActionButton: FloatingActionButton(
child: const Icon(Icons.add),
onPressed: () => Get.to(() => const AddEditExpensePage()),
),
);
}
}