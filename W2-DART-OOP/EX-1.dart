enum Skill { FLUTTER, DART, OTHER }

// Address class as required in Q1
class Address {
  final String street;
  final String city;
  final String zipCode;

  const Address(this.street, this.city, this.zipCode);

  @override
  String toString() => '$street, $city, $zipCode';
}

class Employee {
  // Q3 - Make all attributes private
  final String _name;
  final double _baseSalary;
  final List<Skill> _skills;
  final Address _address;
  final int _yearsOfExperience;

  // Q2 - Update constructor
  Employee(
    this._name,
    this._baseSalary,
    this._skills,
    this._address,
    this._yearsOfExperience,
  );

  // Q2 - Named constructor example: mobileDeveloper
  Employee.mobileDeveloper(String name, Address address, int yearsOfExperience)
      : _name = name,
        _baseSalary = 40000,
        _skills = const [Skill.FLUTTER, Skill.DART],
        _address = address,
        _yearsOfExperience = yearsOfExperience;

  // Q3 - Getter methods
  String get name => _name;
  double get baseSalary => _baseSalary;
  List<Skill> get skills => List.unmodifiable(_skills);
  Address get address => _address;
  int get yearsOfExperience => _yearsOfExperience;

  // Q4 - Compute salary method
  double computeSalary() {
    double salary = _baseSalary;

    // Add experience bonus
    salary += _yearsOfExperience * 2000;

    // Add skill-based bonuses
    for (var skill in _skills) {
      switch (skill) {
        case Skill.FLUTTER:
          salary += 5000;
          break;
        case Skill.DART:
          salary += 3000;
          break;
        case Skill.OTHER:
          salary += 1000;
          break;
      }
    }
    return salary;
  }

  
  void printDetails() {
    print('Employee: $_name');
    print('Address: $_address');
    print('Years of Experience: $_yearsOfExperience');
    print('Skills: ${_skills.map((s) => s.name).join(", ")}');
    print('Computed Salary: \$${computeSalary()}');
    print('-------------------------------');
  }
}

void main() {
 
  var emp1 = Employee(
    'Sokea',
    40000,
    [Skill.FLUTTER, Skill.OTHER],
    const Address('123 Main St', 'Phnom Penh', '12000'),
    3,
  );
  emp1.printDetails();

  
  var emp2 = Employee.mobileDeveloper(
    'Ronan',
    const Address('456 Tech Ave', 'Siem Reap', '13000'),
    5,
  );
  emp2.printDetails();
}
