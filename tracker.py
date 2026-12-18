# project + installment 6
# Author: Ken Michael I. Paguio
# Laboratory Activity 6 in Advanced Programming - Installment 6

def print_banner():
    """Print the program banner."""
    print("=" * 40)
    print("\t     EXPENSE TRACKER")
    print("This is where the pollitians get their money.")
    print("=" * 40)


def print_menu():
    """Print the main menu."""
    print("\nMAIN MENU")
    print("  [1] Add an expense")
    print("  [2] View all expenses")
    print("  [3] Show total spent")
    print("  [4] Exit")


def print_footer(name):
    """Print the footer."""
    print("-" * 40)
    print("Made by: Ken Michael I. Paguio  |  Installment 6")
    print("=" * 40)


def calculate_tax(subtotal, tax_percent):
    """Return the tax on the subtotal."""
    return subtotal * tax_percent / 100


def size_message(amount):
    """Return the size message for an amount."""
    if amount > 200:
        return "  Huge expense - are you sure?"
    elif amount > 100:
        return "  Big expense."
    elif amount > 50:
        return "  Moderate expense."
    else:
        return "  Small expense."


def add_expense(expenses):
    """Ask for one expense and add it to the list."""
    item = input("Item? ")
    amount = float(input("Amount? "))
    category = input("Category? ")
    expenses.append({"item": item, "amount": amount, "category": category})
    print(size_message(amount))


def show_expenses(expenses):
    """Print every expense, numbered."""
    if len(expenses) == 0:
        print("  No expenses yet.")
    else:
        number = 1
        for expense in expenses:
            print(f"  {number}. {expense['item']} ({expense['category']}):\t${expense['amount']}")
            number += 1


def show_total(expenses, tax_percent, budget):
    """Print the count, totals and budget verdict."""
    subtotal = 0
    count = 0
    for expense in expenses:
        subtotal += expense["amount"]
        count += 1
    tax = calculate_tax(subtotal, tax_percent)
    total = subtotal + tax
    over_budget = budget < total
    left = budget - total
    tax_label = f"Tax ({tax_percent:.1f}%):"
    print(f"  {'Expenses:':<14}{count}")
    print(f"  {'Subtotal:':<14}${subtotal:.1f}")
    print(f"  {tax_label:<14}${tax:.1f}")
    print(f"  {'Grand total:':<14}${total:.1f}")
    if over_budget:
        print(f"  Over budget by ${-left:.1f}!")
    elif total > budget * 0.9:
        print(f"  Careful: only ${left:.1f} left.")
    else:
        print(f"  Within budget. ${left:.1f} left.")


def main():
    """Run the expense tracker."""
    print_banner()

    name = input("What's your name? ")
    tax_percent = float(input("Tax rate %? "))
    budget = float(input("Your budget? "))
    print(f"Welcome, {name}!")

    expenses = []
    choice = ""
    print_menu()
    while choice != "4":
        choice = input("Choose 1-4: ")

        if choice == "1":
            add_expense(expenses)
        elif choice == "2":
            show_expenses(expenses)
        elif choice == "3":
            show_total(expenses, tax_percent, budget)
        elif choice == "4":
            print(f"Goodbye, {name}!")
        else:
            print("  Please choose 1, 2, 3 or 4.")

    print_footer(name)


main()