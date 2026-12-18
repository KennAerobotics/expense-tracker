# project + installment 7
# Author: Ken Michael I. Paguio
# Laboratory Activity 6 in Advanced Programming - Installment 7: remembers and never crashes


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
    print("Made by: Ken Michael I. Paguio  |  Installment 7")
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


def ask_number(prompt):
    """Ask until the user types a number.
    Return it as a float."""
    while True:
        try:
            return float(input(prompt))
        except ValueError:
            print("  Please enter a number, e.g. 4.50")


def load_expenses():
    """Load saved expenses from expenses.csv and return the list."""
    expenses = []
    try:
        with open("expenses.csv", "r") as file:
            for line in file:
                line = line.strip()
                if line == "":
                    continue
                parts = line.split(",")
                expenses.append({"item": parts[0], "amount": float(parts[1]), "category": parts[2]})
        print(f"Loaded {len(expenses)} saved expenses.")
    except FileNotFoundError:
        print("No saved expenses yet.")
    return expenses


def save_expenses(expenses):
    """Rewrite expenses.csv with every expense."""
    with open("expenses.csv", "w") as file:
        for expense in expenses:
            file.write(f"{expense['item']},{expense['amount']},{expense['category']}\n")


def add_expense(expenses):
    """Ask for one expense, add it to the list and save the file."""
    item = input("Item? ").strip().replace(",", "")
    amount = ask_number("Amount? ")
    category = input("Category? ").strip().lower()
    expenses.append({"item": item, "amount": amount, "category": category})
    print(size_message(amount))
    save_expenses(expenses)


def show_expenses(expenses):
    """Print every expense, numbered."""
    if len(expenses) == 0:
        print("  No expenses yet.")
    else:
        number = 1
        for expense in expenses:
            print(f"  {number}. {expense['item']} ({expense['category']}):\t${expense['amount']:.2f}")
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
    print(f"  {'Subtotal:':<14}${subtotal:.2f}")
    print(f"  {tax_label:<14}${tax:.2f}")
    print(f"  {'Grand total:':<14}${total:.2f}")
    if over_budget:
        print(f"  Over budget by ${-left:.2f}!")
    elif total > budget * 0.9:
        print(f"  Careful: only ${left:.2f} left.")
    else:
        print(f"  Within budget. ${left:.2f} left.")


def main():
    """Run the expense tracker."""
    print_banner()

    expenses = load_expenses()

    name = input("What's your name? ").strip().title()
    tax_percent = ask_number("Tax rate %? ")
    budget = ask_number("Your budget? ")
    print(f"Welcome, {name}!")

    choice = ""
    print_menu()
    while choice != "4":
        print_menu()
        choice = input("Choose 1-4: ").strip()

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