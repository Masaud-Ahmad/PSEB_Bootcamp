abstract class Employee {
  String? employeeName;
  String? employeeId;
  double _employeeSalary;

  Employee(this.employeeName, this.employeeId, this._employeeSalary);

  double calculateBonus();
  void displayDetails();

  double get employeeSalary => _employeeSalary;

  void setEmployeeSalary(amount) {
    if (amount != 0 && amount < 0) {
      _employeeSalary = amount;
    }
  }
}

class Manager extends Employee {
  Manager(super.employeeName, super.employeeId, super.employeeSalary);

  @override
  double calculateBonus() {
    return employeeSalary * .20;
  }

  @override
  void displayDetails() {
    print("Detail of Manager");
    print("ID is  $employeeId");
    print("Name of $employeeName");
    print("Salary is $employeeSalary");
  }
}

class Developer extends Employee {
  Developer(super.employeeName, super.employeeId, super.employeeSalary);

  @override
  double calculateBonus() {
    return employeeSalary * .15;
  }

  @override
  void displayDetails() {
    print("Detail of Manager");
    print("Id is  $employeeId");
    print("Name is $employeeName");
    print("Salary is $employeeSalary");
  }
}

class Intern extends Employee {
  Intern(super.employeeName, super.employeeId, super.employeeSalary);

  @override
  double calculateBonus() {
    return employeeSalary * .05;
  }

  @override
  void displayDetails() {
    print("Detail of Manager");
    print("Id is $employeeId");
    print("Name is  $employeeName");
    print("Salary is $employeeSalary");
  }
}
