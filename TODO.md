# TODO: Convert to Monthly Expense Manager

- [x] Rename `attendance_model.dart` to `expense_model.dart` and update the class to `ExpenseData` with fields: income (double), rent (double), food (double), transport (double), other (double), and a getter for remainingBalance = income - (rent + food + transport + other).
- [x] Update `input_screen.dart`: Change form fields to Monthly Income, Rent/EMI, Food Expenses, Transport Expenses, Other Expenses. Update validation: income must be positive, others non-negative. Change button text to "Calculate Balance".
- [x] Update `result_screen.dart`: Display Monthly Income, Rent/EMI, Food Expenses, Transport Expenses, Other Expenses, Remaining Balance. Color code remaining balance: green if >=0 with success message, red if <0 with warning "You are overspending!".
- [x] Update `main.dart`: Change app title to 'Monthly Expense Manager'.
- [x] Update all imports in `input_screen.dart` and `result_screen.dart` to reference `expense_model.dart`.
- [x] Run the app to verify functionality.
