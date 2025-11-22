import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartexpensemanager/controller/expense_controller.dart';
import '../../services/pdf_service.dart';


class ReportsPage extends StatefulWidget {
const ReportsPage({Key? key}) : super(key: key);


@override
State<ReportsPage> createState() => _ReportsPageState();
}


class _ReportsPageState extends State<ReportsPage> {
int _year = DateTime.now().year;
int _month = DateTime.now().month;


@override
Widget build(BuildContext context) {
final ctrl = Get.find<ExpenseController>();
return Scaffold(
appBar: AppBar(title: const Text('Reports')),
body: Padding(
padding: const EdgeInsets.all(12.0),
child: Column(
children: [
Row(children: [
DropdownButton<int>(value: _month, items: List.generate(12, (i) => DropdownMenuItem(value: i+1, child: Text('${i+1}'))), onChanged: (v) => setState(() => _month = v!)),
const SizedBox(width: 12),
DropdownButton<int>(value: _year, items: List.generate(5, (i) => DropdownMenuItem(value: DateTime.now().year - i, child: Text('${DateTime.now().year - i}'))), onChanged: (v) => setState(() => _year = v!)),
const Spacer(),
ElevatedButton(onPressed: () => PDFService.printReport(_year, _month, ctrl), child: const Text('Export PDF'))
]),
const SizedBox(height: 20),
Obx(() {
final total = ctrl.totalMonth(_year, _month);
final cat = ctrl.categoryWise(_year, _month);
return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
Text('Total: ₹${total.toStringAsFixed(2)}'),
const SizedBox(height: 8),
...cat.entries.map((e) => ListTile(title: Text(e.key), trailing: Text('₹${e.value.toStringAsFixed(2)}'))),
]);
})
],
),
),
);
}
}