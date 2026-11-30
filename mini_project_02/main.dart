import 'ems_mini_project_02.dart';

void main() {
  Manager manager = Manager("Masaud Ahamd", "EM47", 200000);
  Developer developer = Developer("Ahmad", "ED00", 40000);
  Intern intern = Intern("Khan", "EI01", 10000);

  List<Employee> employee = [manager, developer, intern];

  for (var employee in employee) {
    employee.displayDetails();
    print("${employee.calculateBonus()}");
  }
}
