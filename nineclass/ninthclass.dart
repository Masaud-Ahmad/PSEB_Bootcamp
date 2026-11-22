// Task 1: Student Management System

class Student {
  String name;
  String rollNumber;
  double marks;

  // Constructor
  Student(this.name, this.rollNumber, this.marks);

  // Display Student Details
  void displayDetails() {
    print('Student Name: $name');
    print('Roll Number: $rollNumber');
    print('Marks: $marks');
    print('-------------------------');
  }
}

// Task 2: Bank Account

class BankAccount {
  String accountHolder;
  String accountNumber;
  double balance;

  // Constructor
  BankAccount(this.accountHolder, this.accountNumber, this.balance);

  // Deposit Money
  void deposit(double amount) {
    if (amount > 0) {
      balance += amount;
      print('Deposited: \$${amount.toStringAsFixed(2)}');
      print('Updated Balance: \$${balance.toStringAsFixed(2)}');
    } else {
      print('Invalid Deposit Amount!');
    }
  }

  // Withdraw Money
  void withdraw(double amount) {
    if (amount > 0 && amount <= balance) {
      balance -= amount;
      print('Withdrawn: \$${amount.toStringAsFixed(2)}');
      print('Remaining Balance: \$${balance.toStringAsFixed(2)}');
    } else if (amount > balance) {
      print('Insufficient Balance!');
    } else {
      print('Invalid Withdrawal Amount!');
    }
  }

  // Display Account Information
  void displayAccountInfo() {
    print('Account Holder: $accountHolder');
    print('Account Number: $accountNumber');
    print('Current Balance: \$${balance.toStringAsFixed(2)}');
    print('-----------------------------------');
  }
}

// Task 3: Car Showroom

class Car {
  String? brand;
  String? model;
  double? price;

  // Constructor
  Car(this.brand, this.model, this.price);

  // Display Information
  void displayInfo() {
    print("Car Brand: $brand");
    print("Car Model: $model");
    print("Car Price: $price");
  }

  // Apply 10% Discount
  void applyDiscount() {
    double discount = price! * 0.10;

    price = price! - discount;

    print("Discount: $discount");
    print("Final Price: $price");
  }
}

// Task 4: Library Management

class Book {
  String? title;
  String? author;
  double? price;

  // Constructor
  Book(this.title, this.author, this.price);

  // Display Information
  void displayInfo() {
    print("Book Title: $title");
    print("Book Author: $author");
    print("Book Price: $price");
  }
}

// Task 5: Employee Salary

class Employee {
  String? name;
  String? designation;
  double? salary;

  // Constructor
  Employee(this.name, this.designation, this.salary);

  // Display Employee Information
  void displayInfo() {
    print("Employee Name: $name");
    print("Designation: $designation");
    print("Monthly Salary: $salary");
  }

  // Calculate Annual Bonus
  void calculateBonus() {
    double annualSalary = salary! * 12;

    double bonus = annualSalary * 0.15;

    print("Annual Salary: $annualSalary");
    print("15% Annual Bonus: $bonus");
  }
}

// Q6: Secure Bank Account

class BankAccounts {
  double _balance;

  // Constructor
  BankAccounts(this._balance);

  // Getter
  double getBalance() {
    return _balance;
  }

  // Deposit Method
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print("Successfully Deposited: $amount");
      print("Updated Balance: $_balance");
    } else {
      print("Invalid Deposit Amount!");
    }
  }

  // Withdrawal Method
  void withdraw(double amount) {
    if (amount > 0 && amount <= _balance) {
      _balance -= amount;
      print("Successfully Withdrawn: $amount");
      print("Remaining Balance: $_balance");
    } else if (amount > _balance) {
      print("Insufficient Balance!");
    } else {
      print("Invalid Withdrawal Amount!");
    }
  }
}

// Q7: Student Marks Protection

class Students {
  double _marks;

  // Constructor
  Students(this._marks);

  // Getter
  double getMarks() {
    return _marks;
  }

  // Setter
  void setMarks(double marks) {
    if (marks >= 0 && marks <= 100) {
      _marks = marks;
      print("Marks Successfully Updated!");
    } else {
      print("Invalid Marks! Enter marks between 0 and 100.");
    }
  }

  // Display Marks
  void displayMarks() {
    print("Student Marks: $_marks");
  }
}

// Q8: ATM Machine

class ATM {
  int _pin;
  double _balance;

  // Constructor
  ATM(this._pin, this._balance);

  // Verify PIN
  bool verifyPin(int enteredPin) {
    if (enteredPin == _pin) {
      print("Correct PIN! Access Granted.");
      return true;
    } else {
      print("Incorrect PIN! Access Denied.");
      return false;
    }
  }

  // Withdrawal Method
  void withdraw(int enteredPin, double amount) {
    if (verifyPin(enteredPin)) {
      if (amount > 0 && amount <= _balance) {
        _balance -= amount;

        print("Successfully Withdrawn: $amount");
        print("Remaining Balance: $_balance");
      } else if (amount > _balance) {
        print("Insufficient Balance!");
      } else {
        print("Invalid Withdrawal Amount!");
      }
    }
  }

  // Display Balance
  void displayBalance() {
    print("Current Balance: $_balance");
  }
}

class Employees {
  String _name;
  double _salary;

  Employees(this._name, this._salary);

  // Getter for name
  String get name {
    return _name;
  }

  // Setter for name
  set name(String newName) {
    _name = newName;
  }

  // Getter for salary
  double get salary {
    return _salary;
  }

  // Setter for salary
  set salary(double newSalary) {
    if (newSalary >= 0) {
      _salary = newSalary;
    } else {
      print("Salary cannot be negative!");
    }
  }

  void displayEmployee() {
    print("Employee Name: $_name");
    print("Employee Salary: $_salary");
  }
}

class Wallet {
  double _balance;

  Wallet(this._balance);

  // Getter to check balance
  double get balance {
    return _balance;
  }

  // Add money
  void addMoney(double amount) {
    if (amount > 0) {
      _balance += amount;
      print("$amount added successfully!");
    } else {
      print("Invalid amount!");
    }
  }

  // Purchase an item
  void purchase(double price) {
    if (price <= 0) {
      print("Invalid purchase amount!");
    } else if (price <= _balance) {
      _balance -= price;
      print("Purchase successful!");
    } else {
      print("Insufficient funds!");
    }
  }

  // Display balance
  void checkBalance() {
    print("Wallet Balance: $_balance");
  }
}

//Task 11:
class Animal {
  void eat() {
    print("Animal is eating.");
  }
}

class Dog extends Animal {
  void bark() {
    print("Dog is barking.");
  }
}

//Task 12:

class Grandfather {
  void land() {
    print("Grandfather owns land.");
  }
}

class Father extends Grandfather {
  void car() {
    print("Father owns a car.");
  }
}

class Son extends Father {
  void bike() {
    print("Son owns a bike.");
  }
}

//Task 13:

class Vehicle {
  void startEngine() {
    print("Vehicle engine started.");
  }
}

class Cars extends Vehicle {
  void drive() {
    print("Car is driving.");
  }
}

class Bike extends Vehicle {
  void ride() {
    print("Bike is riding.");
  }
}

class Truck extends Vehicle {
  void load() {
    print("Truck is loading goods.");
  }
}

//Task 15:
// Parent Class
class Person {
  String name;
  int age;

  Person(this.name, this.age);

  void displayPerson() {
    print("Name: $name");
    print("Age: $age");
  }
}

class Student1 extends Person {
  Student1(String name, int age) : super(name, age);

  void study() {
    print("$name is studying.");
  }
}

class Teacher extends Person {
  Teacher(String name, int age) : super(name, age);

  void teach() {
    print("$name is teaching.");
  }
}

mixin CanTeach {
  void teachStudents() {
    print("Teaching students.");
  }
}

class TeachingAssistant extends Student1 with CanTeach {
  TeachingAssistant(String name, int age) : super(name, age);
}

class Animals {
  void makeSound() {
    print("Animal makes a sound.");
  }
}

class Dogs extends Animals {
  @override
  void makeSound() {
    print("Dog says: Woof Woof!");
  }
}

class Cat extends Animals {
  @override
  void makeSound() {
    print("Cat says: Meow Meow!");
  }
}

class Cow extends Animals {
  @override
  void makeSound() {
    print("Cow says: Moo Moo!");
  }
}

class Payment {
  void pay() {
    print("Making a payment.");
  }
}

class JazzCash extends Payment {
  @override
  void pay() {
    print("Payment through JazzCash.");
  }
}

class EasyPaisa extends Payment {
  @override
  void pay() {
    print("Payment through EasyPaisa.");
  }
}

class CreditCard extends Payment {
  @override
  void pay() {
    print("Payment through Credit Card.");
  }
}

// Parent Class
class Shape {
  void calculateArea() {
    print("Calculating Shape Area");
  }
}

// Child Class 1
class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  void calculateArea() {
    double area = 3.14 * radius * radius;
    print("Circle Area: $area");
  }
}

// Child Class 2
class Rectangle extends Shape {
  double length;
  double width;

  Rectangle(this.length, this.width);

  @override
  void calculateArea() {
    double area = length * width;
    print("Rectangle Area: $area");
  }
}

// Child Class 3
class Square extends Shape {
  double side;

  Square(this.side);

  @override
  void calculateArea() {
    double area = side * side;
    print("Square Area: $area");
  }
}

// Parent Class
class EmployeeBonus {
  double salary;

  EmployeeBonus(this.salary);

  void calculateBonus() {
    print("Calculating Employee Bonus");
  }
}

// Child Class 1
class Manager extends EmployeeBonus {
  Manager(double salary) : super(salary);

  @override
  void calculateBonus() {
    double bonus = salary * 0.20;
    print("Manager Bonus: $bonus");
  }
}

// Child Class 2
class Developer extends EmployeeBonus {
  Developer(double salary) : super(salary);

  @override
  void calculateBonus() {
    double bonus = salary * 0.15;
    print("Developer Bonus: $bonus");
  }
}

// Child Class 3
class Intern extends EmployeeBonus {
  Intern(double salary) : super(salary);

  @override
  void calculateBonus() {
    double bonus = salary * 0.05;
    print("Intern Bonus: $bonus");
  }
}
