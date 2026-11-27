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
