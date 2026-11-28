import 'tenthclass.dart';

void main() {
  Jazz jazz = Jazz(5000);
  jazz.pay();

  EasyPaisa easyPaisa = EasyPaisa(5000);
  easyPaisa.pay();

  Dog dog = Dog();
  dog.makeSound();

  Cat cat = Cat();
  cat.makeSound();

  Cow cow = Cow();
  cow.makeSound();

  Car car = Car();

  car.startEngine();
  car.stopEngine();

  Bike bike = Bike();

  bike.startEngine();
  bike.stopEngine();

  Rectangle rectangle = Rectangle(10, 5);

  Circle circle = Circle(7);

  print("Rectangle Area: ${rectangle.calculateArea()}");

  print("Circle Area: ${circle.calculateArea()}");

  SmartLight light = SmartLight();

  light.turnOn();
  light.turnOff();

  SmartFan fan = SmartFan();

  fan.turnOn();
  fan.turnOff();

  FullTimeEmployee fullTime = FullTimeEmployee(50000);

  PartTimeEmployee partTime = PartTimeEmployee(80, 500);

  print("Full Time Salary: ${fullTime.calculateSalary()}");

  print("Part Time Salary: ${partTime.calculateSalary()}");
  SmartPhone phone = SmartPhone();

  phone.takePicture();

  phone.playMusic();

  BikeDelivery bike1 = BikeDelivery();
  CarDelivery car1 = CarDelivery();
  DroneDelivery drone1 = DroneDelivery();

  bike1.deliverOrder();

  car1.deliverOrder();

  drone1.deliverOrder();
  MyBankAccount account = MyBankAccount();

  account.deposit(5000);

  account.withdraw(2000);

  account.showBalance();
  PrinterScanner machine = PrinterScanner();

  machine.turnOn();
  machine.printDocument();
  machine.scanDocument();
}
