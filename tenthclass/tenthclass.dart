abstract class Payment {
  int? amount;

  Payment(this.amount);

  void pay();
}

class Jazz extends Payment {
  Jazz(super.amount);
  @override
  void pay() {
    print("Amount is paying by Jazz $amount");
  }
}

class EasyPaisa extends Payment {
  EasyPaisa(super.amount);

  @override
  void pay() {
    print("Amount is paying by Easy Paisa $amount");
  }
}

abstract class Animal {
  void makeSound();
}

class Dog extends Animal {
  @override
  void makeSound() {
    print('Woof!');
  }
}

class Cat extends Animal {
  @override
  void makeSound() {
    print('Meow!');
  }
}

class Cow extends Animal {
  @override
  void makeSound() {
    print('Moo!');
  }
}

abstract class Vehicle {
  void startEngine();
  void stopEngine();
}

class Car implements Vehicle {
  @override
  void startEngine() {
    print("Car engine started");
  }

  @override
  void stopEngine() {
    print("Car engine stopped");
  }
}

class Bike implements Vehicle {
  @override
  void startEngine() {
    print("Bike engine started");
  }

  @override
  void stopEngine() {
    print("Bike engine stopped");
  }
}

abstract class Shape {
  double calculateArea();
}

class Rectangle implements Shape {
  double length;
  double width;

  Rectangle(this.length, this.width);

  @override
  double calculateArea() {
    return length * width;
  }
}

class Circle implements Shape {
  double radius;

  Circle(this.radius);

  @override
  double calculateArea() {
    return 3.14 * radius * radius;
  }
}

abstract class SmartDevice {
  void turnOn();

  void turnOff();
}

class SmartLight implements SmartDevice {
  @override
  void turnOn() {
    print("Smart Light is turned ON. Light is glowing.");
  }

  @override
  void turnOff() {
    print("Smart Light is turned OFF. Light is stopped.");
  }
}

class SmartFan implements SmartDevice {
  @override
  void turnOn() {
    print("Smart Fan is turned ON. Fan is rotating.");
  }

  @override
  void turnOff() {
    print("Smart Fan is turned OFF. Fan is stopped.");
  }
}

abstract class Employee {
  double calculateSalary();
}

class FullTimeEmployee implements Employee {
  double monthlySalary;

  FullTimeEmployee(this.monthlySalary);

  @override
  double calculateSalary() {
    return monthlySalary;
  }
}

class PartTimeEmployee implements Employee {
  double hoursWorked;
  double hourlyRate;

  PartTimeEmployee(this.hoursWorked, this.hourlyRate);

  @override
  double calculateSalary() {
    return hoursWorked * hourlyRate;
  }
}

abstract class Camera {
  void takePicture();
}

abstract class MusicPlayer {
  void playMusic();
}

class SmartPhone implements Camera, MusicPlayer {
  @override
  void takePicture() {
    print("SmartPhone is taking a picture.");
  }

  @override
  void playMusic() {
    print("SmartPhone is playing music.");
  }
}

abstract class Delivery {
  void deliverOrder();
}

class BikeDelivery implements Delivery {
  @override
  void deliverOrder() {
    print("Order is delivered using a Bike.");
  }
}

class CarDelivery implements Delivery {
  @override
  void deliverOrder() {
    print("Order is delivered using a Car.");
  }
}

class DroneDelivery implements Delivery {
  @override
  void deliverOrder() {
    print("Order is delivered using a Drone.");
  }
}

abstract class BankAccount {
  void deposit(double amount);

  void withdraw(double amount);

  void showBalance();
}

class MyBankAccount implements BankAccount {
  double _balance = 0;

  @override
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print("$amount deposited successfully.");
    } else {
      print("Invalid deposit amount.");
    }
  }

  @override
  void withdraw(double amount) {
    if (amount > 0 && amount <= _balance) {
      _balance -= amount;
      print("$amount withdrawn successfully.");
    } else {
      print("Insufficient balance or invalid amount.");
    }
  }

  @override
  void showBalance() {
    print("Current Balance: $_balance");
  }
}

abstract class Printable {
  void printDocument();
}

abstract class Scannable {
  void scanDocument();
}

abstract class Machine {
  void turnOn();
}

class PrinterScanner extends Machine implements Printable, Scannable {
  @override
  void turnOn() {
    print("Machine is turned ON.");
  }

  @override
  void printDocument() {
    print("Printer is printing the document.");
  }

  @override
  void scanDocument() {
    print("Scanner is scanning the document.");
  }
}
