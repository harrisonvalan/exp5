class ExpenseData {
  double income;
  double rent;
  double food;
  double transport;
  double other;

  ExpenseData({
    required this.income,
    required this.rent,
    required this.food,
    required this.transport,
    required this.other,
  });

  double get remainingBalance => income - (rent + food + transport + other);
}
