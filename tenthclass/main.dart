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
}
