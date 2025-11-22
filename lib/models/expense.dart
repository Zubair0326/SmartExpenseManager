import 'package:hive/hive.dart';

class Expense {
  int id;
  double amount;
  String category;
  String note;
  DateTime date;

  Expense({
    required this.id,
    required this.amount,
    required this.category,
    required this.note,
    required this.date,
  });
}

class ExpenseAdapter extends TypeAdapter<Expense> {
  @override
  final int typeId = 0;

  @override
  Expense read(BinaryReader reader) {
    return Expense(
      id: reader.readInt(),
      amount: reader.readDouble(),
      category: reader.readString(),
      note: reader.readString(),
      date: DateTime.parse(reader.readString()),
    );
  }

  @override
  void write(BinaryWriter writer, Expense obj) {
    writer.writeInt(obj.id);
    writer.writeDouble(obj.amount);
    writer.writeString(obj.category);
    writer.writeString(obj.note);
    writer.writeString(obj.date.toIso8601String());
  }
}
