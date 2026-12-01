import './model/expense.dart';
void main() {
final coffee = Expense(
title: 'Expresso',
amount: 4.50,
date: DateTime.now(),
category: ExpenseType.food,
);

print(coffee.id);
}