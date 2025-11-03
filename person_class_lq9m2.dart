class Person {
  String name;
  int age;
  String? email;

  // Default constructor
  Person(this.name, this.age, [this.email]);

  // Named constructor
  Person.guest() {
    name = 'Guest';
    age = 0;
    email = null;
  }

  // Another named constructor
  Person.fromMap(Map<String, dynamic> map) {
    name = map['name'] ?? '';
    age = map['age'] ?? 0;
    email = map['email'];
  }

  @override
  String toString() {
    return 'Person{name: $name, age: $age, email: $email}';
  }
}

// Example usage:
void main() {
  // Using default constructor
  var person1 = Person('John Doe', 30, 'john@example.com');
  print(person1);

  // Using named constructor
  var person2 = Person.guest();
  print(person2);

  // Using another named constructor
  var person3 = Person.fromMap({
    'name': 'Jane Smith',
    'age': 25,
    'email': 'jane@example.com'
  });
  print(person3);
}