import 'dart:io';

void main() {
  double balance = 100000;
  int failedAttempts = 0;
  bool running = true;

  print("Welcome to the ATM");

  while (running) {
    print("\n1. Check Balance");
    print("2. Deposit");
    print("3. Withdraw");
    print("4. Exit");
    stdout.write("Choose an option: ");

    String? input = stdin.readLineSync();
    int choice = int.tryParse(input ?? '') ?? 0;

    if (choice == 1) {
      print("Your balance is ₦$balance");

    } else if (choice == 2) {
      stdout.write("Enter amount to deposit: ");
      double? amount = double.tryParse(stdin.readLineSync() ?? '');

      if (amount == null || amount <= 0) {
        print("Please enter a valid amount.");
      } else {
        balance += amount;
        print("Deposit successful. New balance: ₦$balance");
      }

    } else if (choice == 3) {
      if (failedAttempts >= 3) {
        print("Your card is blocked due to too many failed attempts.");
        running = false;
        continue;
      }

      stdout.write("Enter amount to withdraw: ");
      double? amount = double.tryParse(stdin.readLineSync() ?? '');

      if (amount == null || amount <= 0) {
        print("Please enter a valid amount.");
      } else if (amount > balance) {
        failedAttempts++;
        print("Insufficient funds. Failed attempt $failedAttempts of 3.");

        if (failedAttempts >= 3) {
          print("Too many failed attempts. Your card is now blocked.");
          running = false;
        }
      } else {
        balance -= amount;
        failedAttempts = 0;
        print("Withdrawal successful. Remaining balance: ₦$balance");
      }

    } else if (choice == 4) {
      print("Thank you for using the ATM. Goodbye!");
      running = false;

    } else {
      print("Invalid option. Please choose 1 to 4.");
    }
  }
}

