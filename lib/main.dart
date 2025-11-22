import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:smartexpensemanager/view/home_page.dart';
import 'bindings/initial_binding.dart';
import 'models/expense.dart';


Future<void> main() async {
WidgetsFlutterBinding.ensureInitialized();
await Hive.initFlutter();
Hive.registerAdapter(ExpenseAdapter());
await Hive.openBox<Expense>('expenses');


runApp(const SmartExpenseApp());
}


class SmartExpenseApp extends StatelessWidget {
const SmartExpenseApp({Key? key}) : super(key: key);


@override
Widget build(BuildContext context) {
return GetMaterialApp(
debugShowCheckedModeBanner: false,
title: 'SmartExpense',
initialBinding: InitialBinding(),
home: const HomePage(),
);
}
}