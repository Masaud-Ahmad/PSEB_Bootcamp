void printEvenNumbers() {
  for (int i = 1; i <= 50; i++) {
    if (i % 2 == 0)
      if (i != 42) {
        print(i);
      }
  }
}


class BankAccount {
  double balance = 0;

  void depositMoney(double amount) {
    balance = balance + amount;
  }

  void displayBalance() {
    print("Balance: $balance");
  }
}

void main() {

  // Creating two objects
  BankAccount account1 = BankAccount();
  BankAccount account2 = BankAccount();

  // Depositing money
  account1.depositMoney(5000);
  account1.depositMoney(2000);

  account2.depositMoney(10000);
  account2.depositMoney(3000);

  // Display balances
  print("Account 1:");
  account1.displayBalance();

  print("Account 2:");
  account2.displayBalance();

  
  printEvenNumbers();

  List<int> papers = [80, 45, 65, 30, 90, 50, 75, 40];

  List<int> passMarks = [];
  List<int> failMarks = [];

  for (int marks in papers) {
    if (marks > 50) {
      passMarks.add(marks);
    } else {
      failMarks.add(marks);
    }
  }

  print("Original Papers: $papers");
  print("Pass Marks: $passMarks");
  print("Fail Marks: $failMarks");
}
