import 'package:get/get.dart';
import '../models/expense.dart';
import '../services/db_service.dart';
import '../services/categorizer_service.dart';


class ExpenseController extends GetxController {
var expenses = <Expense>[].obs;


@override
void onInit() {
super.onInit();
loadExpenses();
}


void loadExpenses() {
expenses.value = DBService.getAll();
}


Future<void> addExpense(double amount, String note,
    {String? category, DateTime? date}) async {
  
  final cat = category ?? CategorizerService.autoCategorize(note, amount);

  final box = DBService.getBox();

  final e = Expense(
    id: box.length + 1,  // auto id
    amount: amount,
    note: note,
    category: cat,
    date: date ?? DateTime.now(),
  );

  await DBService.addExpense(e);
  loadExpenses();
}



Future<void> editExpense(int index, double amount, String note,
    {String? category, DateTime? date}) async {
  
  final old = expenses[index];

  final cat = category ?? CategorizerService.autoCategorize(note, amount);

  final e = Expense(
    id: old.id, // keep same id
    amount: amount,
    note: note,
    category: cat,
    date: date ?? DateTime.now(),
  );

  await DBService.updateExpense(index, e);
  loadExpenses();
}



Future<void> deleteExpense(int index) async {
await DBService.deleteExpense(index);
loadExpenses();
}


// Simple analytics
double totalMonth(int year, int month) {
final list = expenses.where((e) => e.date.year == year && e.date.month == month);
return list.fold(0.0, (p, e) => p + e.amount);
}


Map<String, double> categoryWise(int year, int month) {
final map = <String, double>{};
final list = expenses.where((e) => e.date.year == year && e.date.month == month);
for (var e in list) {
map[e.category] = (map[e.category] ?? 0) + e.amount;
}
return map;
}
}