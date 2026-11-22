import 'ninthclass.dart';

void main() {
  // Task 1: Student Objects

  Student student1 = Student("Masaud", '23PWCSE2296', 73);
  Student student2 = Student("Khan", '23PWCSE2290', 83);
  Student student3 = Student("Ahmad", '23PWCSE2299', 73);

  print("===== STUDENT DETAILS =====");

  student1.displayDetails();
  student2.displayDetails();
  student3.displayDetails();

  // Task 2: Bank Account

  print("\n===== BANK ACCOUNT =====");

  BankAccount bankAccount = BankAccount("Masaud Ahmad", "123422123", 56000);

  bankAccount.deposit(3234);
  bankAccount.withdraw(25000);
  bankAccount.displayAccountInfo();

  // Task 3: Car Showroom

  print("\n===== CAR SHOWROOM =====");

  Car car1 = Car("Toyota", "Corolla", 5000000);
  Car car2 = Car("Honda", "Civic", 6000000);
  Car car3 = Car("Suzuki", "Alto", 2500000);

  car1.displayInfo();
  car1.applyDiscount();

  car2.displayInfo();
  car2.applyDiscount();

  car3.displayInfo();
  car3.applyDiscount();

  // Task 4: Library Management

  print("\n===== BOOKS ABOVE 1000 =====");

  Book book1 = Book("Dart Programming", "John", 1500);
  Book book2 = Book("Flutter Development", "Ali", 2500);
  Book book3 = Book("Python Basics", "Ahmed", 800);
  Book book4 = Book("Java Programming", "David", 1200);
  Book book5 = Book("C++ Programming", "Smith", 900);

  List<Book> books = [book1, book2, book3, book4, book5];

  for (var book in books) {
    if (book.price! > 1000) {
      book.displayInfo();
      print("--------------------");
    }
  }

  // Task 5: Employee Salary

  print("\n===== EMPLOYEE INFORMATION =====");

  Employee emp1 = Employee("Ali Khan", "Flutter Developer", 50000);

  emp1.displayInfo();
  emp1.calculateBonus();

  // Q6: Secure Bank Account

  print("===== Q6: SECURE BANK ACCOUNT =====");

  BankAccounts bankAccounts = BankAccounts(50000);

  print("Current Balance: ${bankAccounts.getBalance()}");

  bankAccounts.deposit(10000);

  bankAccounts.withdraw(15000);

  bankAccounts.withdraw(100000);

  // Q7: Student Marks Protection

  print("\n===== Q7: STUDENT MARKS PROTECTION =====");

  Students students = Students(75);

  students.displayMarks();

  students.setMarks(90);

  students.displayMarks();

  students.setMarks(120);

  students.displayMarks();

  // Q8: ATM Machine

  print("\n===== Q8: ATM MACHINE =====");

  ATM atm = ATM(2245, 50000);

  // Correct PIN
  atm.withdraw(2245, 10000);

  // Incorrect PIN
  atm.withdraw(1234, 5000);

  // Insufficient Balance
  atm.withdraw(2245, 100000);

  // Display Remaining Balance
  atm.displayBalance();

  Employees emp = Employees("Masaud", 50000);

  emp.displayEmployee();

  print("\nUpdating Employee Information:");

  emp.name = "Ahmad";
  emp.salary = 60000;

  emp.displayEmployee();

  print("\nTrying Negative Salary:");

  emp.salary = -5000;

  emp.displayEmployee();

  Wallet myWallet = Wallet(5000);

  // Initial balance
  myWallet.checkBalance();

  // Add money
  myWallet.addMoney(2000);

  // Purchase an item
  myWallet.purchase(3000);

  // Check remaining balance
  myWallet.checkBalance();

  // Try purchasing an expensive item
  myWallet.purchase(10000);

  // Final balance
  myWallet.checkBalance();

  Dog dog = Dog();

  dog.eat();
  dog.bark();

  Son son = Son();
  son.land();

  son.car();
  son.bike();

  Cars car = Cars();
  car.startEngine();
  car.drive();

  print("----------------");

  // Bike object
  Bike bike = Bike();
  bike.startEngine();
  bike.ride();

  print("----------------");

  // Truck object
  Truck truck = Truck();
  truck.startEngine();
  truck.load();

  Student1 s1 = Student1("Ahmad", 21);
  s1.displayPerson();
  s1.study();

  print("---------------");

  Teacher t1 = Teacher("Ali", 35);
  t1.displayPerson();
  t1.teach();

  print("---------------");

  TeachingAssistant ta1 = TeachingAssistant("Masaud", 22);
  ta1.displayPerson();
  ta1.study();
  ta1.teachStudents();

  Dogs dogs = Dogs();
  dogs.makeSound();

  Cat cat = Cat();
  cat.makeSound();

  Cow cow = Cow();
  cow.makeSound();

  Payment payment;

  payment = JazzCash();
  payment.pay();

  payment = EasyPaisa();
  payment.pay();

  payment = CreditCard();
  payment.pay();

  //circle Object
  Circle circle = Circle(5);
  circle.calculateArea();

  print("----------------");

  // Rectangle Object
  Rectangle rectangle = Rectangle(10, 5);
  rectangle.calculateArea();

  print("----------------");

  // Square Object
  Square square = Square(4);
  square.calculateArea();

  Manager manager = Manager(100000);
  manager.calculateBonus();

  print("----------------");

  // Developer Object
  Developer developer = Developer(80000);
  developer.calculateBonus();

  print("----------------");

  // Intern Object
  Intern intern = Intern(30000);
  intern.calculateBonus();
}
