import 'package:hive/hive.dart';
import '../models/expense.dart';


class DBService {
static Box<Expense> getBox() => Hive.box<Expense>('expenses');


static List<Expense> getAll() {
return getBox().values.toList()
..sort((a, b) => b.date.compareTo(a.date));
}


static Future<void> addExpense(Expense e) async {
await getBox().add(e);
}


static Future<void> updateExpense(int index, Expense e) async {
final key = getBox().keyAt(index);
await getBox().put(key, e);
}


static Future<void> deleteExpense(int index) async {
final key = getBox().keyAt(index);
await getBox().delete(key);
}
}