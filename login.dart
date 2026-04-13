import 'dart:io';

void main() {
  String correctUsername = "tomi_dev";
  String correctPassword = "Dart@2024";
  bool isAccountLocked = false;
  int attempts = 0;

  print("Welcome. Please log in.");

  while (attempts < 3 && !isAccountLocked) {
    stdout.write("\nUsername: ");
    String? username = stdin.readLineSync();

    stdout.write("Password: ");
    String? password = stdin.readLineSync();

    attempts++;

    if (username == correctUsername && password == correctPassword) {
      print("Login successful! Welcome, $username.");
      return;

    } else if (username == correctUsername && password != correctPassword) {
      print("Username is correct but the password is wrong.");

    } else {
      print("Invalid credentials. Please try again.");
    }

    int remaining = 3 - attempts;
    if (remaining > 0) {
      print("Attempts remaining: $remaining");
    }
  }

  isAccountLocked = true;
  print("\nAccount locked. You have exceeded the maximum login attempts.");
  print("Please contact support to regain access.");
}