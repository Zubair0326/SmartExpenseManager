import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:smartexpensemanager/controller/expense_controller.dart';



class PDFService {
static Future<Uint8List> generateMonthlyReport(int year, int month, ExpenseController ctrl) async {
final pdf = pw.Document();
final total = ctrl.totalMonth(year, month);
final cat = ctrl.categoryWise(year, month);


pdf.addPage(
pw.Page(
build: (context) => pw.Column(
crossAxisAlignment: pw.CrossAxisAlignment.start,
children: [
pw.Text('SmartExpense Monthly Report', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
pw.SizedBox(height: 8),
pw.Text('Month: $month / $year'),
pw.SizedBox(height: 12),
pw.Text('Total: ₹${total.toStringAsFixed(2)}'),
pw.SizedBox(height: 12),
pw.Text('Category Breakup:'),
pw.SizedBox(height: 8),
pw.Table.fromTextArray(
context: context,
data: <List<String>>[
<String>['Category', 'Amount'],
...cat.entries.map((e) => [e.key, '₹${e.value.toStringAsFixed(2)}'])
],
),
],
),
),
);


return pdf.save();
}


static Future<void> printReport(int year, int month, ExpenseController ctrl) async {
final bytes = await generateMonthlyReport(year, month, ctrl);
await Printing.layoutPdf(onLayout: (format) async => bytes);
}
}