[1mdiff --git a/tracker.py b/tracker.py[m
[1mindex 53c1b6c..f4053e8 100644[m
[1m--- a/tracker.py[m
[1m+++ b/tracker.py[m
[36m@@ -1,63 +1,119 @@[m
[31m-# project + installment 5[m
[32m+[m[32m# project + installment 6[m
 # Author: Ken Michael I. Paguio[m
[31m-# Laboratory Activity 5 in Advanced Programming - Installment 5[m
[31m-print("=" * 40)[m
[31m-print("\t     EXPENSE TRACKER")[m
[31m-print("This is where the pollitians get their money.")[m
[31m-print("=" * 40)[m
[31m-[m
[31m-name = input("What's your name? ")[m
[31m-tax_percent = float(input("Tax rate %? "))[m
[31m-budget = float(input("Your budget? "))[m
[31m-print(f"Welcome, {name}!")[m
[31m-[m
[31m-subtotal = 0[m
[31m-count = 0[m
[31m-choice = ""[m
[31m-[m
[31m-while choice != "4":[m
[32m+[m[32m# Laboratory Activity 6 in Advanced Programming - Installment 6[m
[32m+[m
[32m+[m[32mdef print_banner():[m
[32m+[m[32m    """Print the program banner."""[m
[32m+[m[32m    print("=" * 40)[m
[32m+[m[32m    print("\t     EXPENSE TRACKER")[m
[32m+[m[32m    print("This is where the pollitians get their money.")[m
[32m+[m[32m    print("=" * 40)[m
[32m+[m
[32m+[m
[32m+[m[32mdef print_menu():[m
[32m+[m[32m    """Print the main menu."""[m
     print("\nMAIN MENU")[m
     print("  [1] Add an expense")[m
[31m-    print("  [2] View all expenses (coming soon)")[m
[32m+[m[32m    print("  [2] View all expenses")[m
     print("  [3] Show total spent")[m
     print("  [4] Exit")[m
[31m-    choice = input("Choose 1-4: ")[m
 [m
[31m-    if choice == "1":[m
[31m-        amount = float(input("Amount? "))[m
[31m-        subtotal += amount[m
[32m+[m
[32m+[m[32mdef print_footer(name):[m
[32m+[m[32m    """Print the footer."""[m
[32m+[m[32m    print("-" * 40)[m
[32m+[m[32m    print("Made by: Ken Michael I. Paguio  |  Installment 6")[m
[32m+[m[32m    print("=" * 40)[m
[32m+[m
[32m+[m
[32m+[m[32mdef calculate_tax(subtotal, tax_percent):[m
[32m+[m[32m    """Return the tax on the subtotal."""[m
[32m+[m[32m    return subtotal * tax_percent / 100[m
[32m+[m
[32m+[m
[32m+[m[32mdef size_message(amount):[m
[32m+[m[32m    """Return the size message for an amount."""[m
[32m+[m[32m    if amount > 200:[m
[32m+[m[32m        return "  Huge expense - are you sure?"[m
[32m+[m[32m    elif amount > 100:[m
[32m+[m[32m        return "  Big expense."[m
[32m+[m[32m    elif amount > 50:[m
[32m+[m[32m        return "  Moderate expense."[m
[32m+[m[32m    else:[m
[32m+[m[32m        return "  Small expense."[m
[32m+[m
[32m+[m
[32m+[m[32mdef add_expense(expenses):[m
[32m+[m[32m    """Ask for one expense and add it to the list."""[m
[32m+[m[32m    item = input("Item? ")[m
[32m+[m[32m    amount = float(input("Amount? "))[m
[32m+[m[32m    category = input("Category? ")[m
[32m+[m[32m    expenses.append({"item": item, "amount": amount, "category": category})[m
[32m+[m[32m    print(size_message(amount))[m
[32m+[m
[32m+[m
[32m+[m[32mdef show_expenses(expenses):[m
[32m+[m[32m    """Print every expense, numbered."""[m
[32m+[m[32m    if len(expenses) == 0:[m
[32m+[m[32m        print("  No expenses yet.")[m
[32m+[m[32m    else:[m
[32m+[m[32m        number = 1[m
[32m+[m[32m        for expense in expenses:[m
[32m+[m[32m            print(f"  {number}. {expense['item']} ({expense['category']}):\t${expense['amount']}")[m
[32m+[m[32m            number += 1[m
[32m+[m
[32m+[m
[32m+[m[32mdef show_total(expenses, tax_percent, budget):[m
[32m+[m[32m    """Print the count, totals and budget verdict."""[m
[32m+[m[32m    subtotal = 0[m
[32m+[m[32m    count = 0[m
[32m+[m[32m    for expense in expenses:[m
[32m+[m[32m        subtotal += expense["amount"][m
         count += 1[m
[31m-        if amount > 200:[m
[31m-            print("  Huge expense - are you sure?")[m
[31m-        elif amount > 100 and amount <= 200:[m
[31m-            print("  Big expense.")[m
[31m-        elif amount > 50 and amount <= 100:[m
[31m-            print("  Moderate expense.")[m
[31m-        else:[m
[31m-            print("  Small expense.")[m
[31m-    elif choice == "2":[m
[31m-        print("  Coming soon: the tracker can't remember each item yet.")[m
[31m-    elif choice == "3":[m
[31m-        tax = subtotal * tax_percent / 100[m
[31m-        total = subtotal + tax[m
[31m-        over_budget = budget < total[m
[31m-        left = budget - total[m
[31m-        tax_label = f"Tax ({tax_percent:.1f}%):"[m
[31m-        print(f"  {'Expenses:':<14}{count}")[m
[31m-        print(f"  {'Subtotal:':<14}${subtotal:.1f}")[m
[31m-        print(f"  {tax_label:<14}${tax:.1f}")[m
[31m-        print(f"  {'Grand total:':<14}${total:.1f}")[m
[31m-        if over_budget:[m
[31m-            print(f"  Over budget by ${-left:.1f}!")[m
[31m-        elif total > budget * 0.9:[m
[31m-            print(f"  Careful: only ${left:.1f} left.")[m
[31m-        else:[m
[31m-            print(f"  Within budget. ${left:.1f} left.")[m
[31m-    elif choice == "4":[m
[31m-        print(f"Goodbye, {name}!")[m
[32m+[m[32m    tax = calculate_tax(subtotal, tax_percent)[m
[32m+[m[32m    total = subtotal + tax[m
[32m+[m[32m    over_budget = budget < total[m
[32m+[m[32m    left = budget - total[m
[32m+[m[32m    tax_label = f"Tax ({tax_percent:.1f}%):"[m
[32m+[m[32m    print(f"  {'Expenses:':<14}{count}")[m
[32m+[m[32m    print(f"  {'Subtotal:':<14}${subtotal:.1f}")[m
[32m+[m[32m    print(f"  {tax_label:<14}${tax:.1f}")[m
[32m+[m[32m    print(f"  {'Grand total:':<14}${total:.1f}")[m
[32m+[m[32m    if over_budget:[m
[32m+[m[32m        print(f"  Over budget by ${-left:.1f}!")[m
[32m+[m[32m    elif total > budget * 0.9:[m
[32m+[m[32m        print(f"  Careful: only ${left:.1f} left.")[m
     else:[m
[31m-        print("  Please choose 1, 2, 3 or 4.")[m
[32m+[m[32m        print(f"  Within budget. ${left:.1f} left.")[m
[32m+[m
[32m+[m
[32m+[m[32mdef main():[m
[32m+[m[32m    """Run the expense tracker."""[m
[32m+[m[32m    print_banner()[m
[32m+[m
[32m+[m[32m    name = input("What's your name? ")[m
[32m+[m[32m    tax_percent = float(input("Tax rate %? "))[m
[32m+[m[32m    budget = float(input("Your budget? "))[m
[32m+[m[32m    print(f"Welcome, {name}!")[m
[32m+[m
[32m+[m[32m    expenses = [][m
[32m+[m[32m    choice = ""[m
[32m+[m[32m    print_menu()[m
[32m+[m[32m    while choice != "4":[m
[32m+[m[32m        choice = input("Choose 1-4: ")[m
[32m+[m
[32m+[m[32m        if choice == "1":[m
[32m+[m[32m            add_expense(expenses)[m
[32m+[m[32m        elif choice == "2":[m
[32m+[m[32m            show_expenses(expenses)[m
[32m+[m[32m        elif choice == "3":[m
[32m+[m[32m            show_total(expenses, tax_percent, budget)[m
[32m+[m[32m        elif choice == "4":[m
[32m+[m[32m            print(f"Goodbye, {name}!")[m
[32m+[m[32m        else:[m
[32m+[m[32m            print("  Please choose 1, 2, 3 or 4.")[m
[32m+[m
[32m+[m[32m    print_footer(name)[m
[32m+[m
 [m
[31m-print("-" * 40)[m
[31m-print("Made by: Ken Michael I. Paguio  |  Installment 5")[m
[31m-print("=" * 40)[m
\ No newline at end of file[m
[32m+[m[32mmain()[m
\ No newline at end of file[m
