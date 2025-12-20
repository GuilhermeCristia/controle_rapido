import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

// Comando para gerar o adapter: flutter packages pub run build_runner build
part 'expense.g.dart';

@HiveType(typeId: 1)
enum Category {
  @HiveField(0)
  alimentacao,

  @HiveField(1)
  transporte,

  @HiveField(2)
  lazer,

  @HiveField(3)
  outros,
}

// Mapeia o enum para uma string legível
String categoryToString(Category category) {
  switch (category) {
    case Category.alimentacao:
      return 'Alimentação';
    case Category.transporte:
      return 'Transporte';
    case Category.lazer:
      return 'Lazer';
    case Category.outros:
      return 'Outros';
    default:
      return '';
  }
}

@HiveType(typeId: 0)
class Expense extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  final String description;

  @HiveField(2)
  final double amount;

  @HiveField(3)
  final DateTime date;

  @HiveField(4)
  final Category category;

  Expense({
    required this.description,
    required this.amount,
    required this.date,
    required this.category,
  }) {
    id = const Uuid().v4();
  }
}
