import 'package:get/get.dart';
import '../controller/expense_controller.dart';



class InitialBinding extends Bindings {
@override
void dependencies() {
Get.put(ExpenseController());
}
}


