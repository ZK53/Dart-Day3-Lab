import 'dart:async';
import 'dart:io';
import 'dart:math';

void task_1() {
  stdout.write("What is your name and favourite color ?");
  List<String?> input = stdin.readLineSync()!.split(" ");
  print("Hello ${input[0]}, your favourite color is ${input[1]}");
}

void task_2() {
  stdout.write("Please enter two numbers: ");
  List<String?> nums = stdin.readLineSync()!.split(" ");
  int num1 = int.parse(nums[0]!);
  int num2 = int.parse(nums[1]!);
  print("The sum: ${num1 + num2}");
}

void task_3() {
  stdout.write("Please enter a number: ");
  String? input = stdin.readLineSync()!;
  int num = int.parse(input);
  for (int i = 0; i <= num; i += 2) {
    print(i);
  }
}

void task_4() {
  stdout.write("Please enter five fruits: ");
  List<String?> fruits = stdin.readLineSync()!.split(" ");
  for (int i = 4; i >= 0; i--) {
    print(fruits[i]);
  }
}

void task_5() {
  stdout.write("Please enter a sentence: ");
  List<String?> sentence = stdin.readLineSync()!.split(" ");
  print("Your sentence have ${sentence.length} words.");
}

void task_6() {
  stdout.write("Please enter 3 integers: ");
  List<String?> ints = stdin.readLineSync()!.split(" ");
  int int1 = int.parse(ints[0]!);
  int int2 = int.parse(ints[1]!);
  int int3 = int.parse(ints[2]!);
  int largest;
  if (int1 > int2 && int1 > int3)
    largest = int1;
  else if (int2 > int3)
    largest = int2;
  else
    largest = int3;
  print("The largest is: $largest");
}

void task_7() {
  stdout.write("Please enter the name and the grade of subject1: ");
  List<String?> sub1 = stdin.readLineSync()!.split(" ");

  stdout.write("Please enter the name and the grade of subject12: ");
  List<String?> sub2 = stdin.readLineSync()!.split(" ");

  stdout.write("Please enter the name and the grade of subject3: ");
  List<String?> sub3 = stdin.readLineSync()!.split(" ");
  Map<String, int> grades = {};
  grades[sub1[0]!] = int.parse(sub1[1]!);
  grades[sub2[0]!] = int.parse(sub2[1]!);
  grades[sub3[0]!] = int.parse(sub3[1]!);

  print(
    "The average = ${(grades[sub1[0]]! + grades[sub2[0]]! + grades[sub3[0]]!) / 3}",
  );
}

void task_8() {
  stdout.write("Please enter a number: ");
  String? input = stdin.readLineSync()!;
  int n = int.parse(input);
  for (int i = 1; i <= 12; i++) {
    print("$n x $i = ${n * i}");
  }
}

void task_9() {
  List<String> countries = ["france", "england", "russia", "germany", "brazil"];
  stdout.write("Please enter a name of a country: ");
  String? country = stdin.readLineSync()!;
  if (countries.contains(country)) {
    print("It exists.");
  } else {
    print("It does not exist.");
  }
}

void task_10() {
  stdout.write("Enter your age: ");
  String? input = stdin.readLineSync()!;
  int age = int.parse(input);
  if (age < 12) {
    print("Child.");
  } else if (age >= 12 && age < 19) {
    print("Teenager.");
  } else {
    print("Adult.");
  }
}

void task_11(List<String> names) {
  for (int i = 0; i < names.length; i++) print("Hello ${names[i]}");
}

void task_12(List<int> ints) {
  for (int i = 0; i < ints.length; i++) {
    if (ints[i] % 2 != 0) {
      print(ints[i]);
    }
  }
}

// task_13
void task_13() {
  stdout.write("Please enter two integers: ");
  List<String?> input = stdin.readLineSync()!.split(" ");
  print("The GCD is: ${getGCD(int.parse(input[0]!), int.parse(input[1]!))}");
}

int getGCD(int x, int y) {
  int min = (x < y) ? x : y;
  int gcd = 1;
  for (int i = min; i >= 1; i--) {
    if (x % i == 0 && y % i == 0) {
      gcd = i;
      break;
    }
  }
  return gcd;
}

// task_14
void task_14() {
  stdout.write("Please enter 10 numbers: ");
  List<String?> input = stdin.readLineSync()!.split(" ");
  for (int i = 0; i < input.length; i++) {
    print(square(int.parse(input[i]!)));
  }
}

int square(int x) => x * x;

// task_15
void task_15() {
  stdout.write("Please enter the temperature in celsius: ");
  String? input = stdin.readLineSync();
  double celsius = double.parse(input!);
  print("The temperature in fahrenheit: ${convertToFahrengeit(celsius)}");
}

double convertToFahrengeit(double celsius) => (celsius * 9 / 5) + 32;

// task_16
void task_16() {
  //TODO
}

// task_17
void task_17() {
  stdout.write("Please enter 5 integers: ");
  List<String?> input = stdin.readLineSync()!.split(" ");
  List<int> ints = [];
  for (int i = 0; i < input.length; i++) {
    ints.add(int.parse(input[i]!));
  }
  print("The sum: ${sum(ints)}");
}

int sum(List<int> nums) {
  int sum = 0;
  for (int i = 0; i < nums.length; i++) {
    sum += nums[i];
  }
  return sum;
}

// task_18
void task_18(List<int> ints, Function(List<int>) callback) {
  ints = callback(ints);
  print(ints);
}

/* // for testing it in the main function
  task_18([45, 23, 28, 49, 37], (ints) {
    ints.sort();
    return ints;
  });
*/

// task_19
void task_19() {
  Map<String, double> employees = {};
  Map<String, double> afterTheIncrease = increasSalary(employees);
}

Map<String, double> increasSalary(Map<String, double> map) {
  List<String> employees = map.keys.toList();
  List<double> salaries = map.values.toList();
  for (int j = 0; j < salaries.length; j++) {
    salaries[j] += salaries[j] * 0.1;
  }
  Map<String, double> newMap = {};
  for (int i = 0; i < employees.length; i++) {
    newMap[employees[i]] = salaries[i];
  }
  return newMap;
}

// task_20
void task_20() {
  stdout.write("Please enter the month and year of birth: ");
  List<String?> input = stdin.readLineSync()!.split(" ");
  int month = 8 - int.parse(input[0]!);
  int year = 2025 - int.parse(input[1]!);
  if (month < 0) {
    month += 12;
    year--;
  }
  print("You are $year and $month");
}

// task 21
void task_21() {
  Map<String, int> students = {};
  for (int i = 1; i <= 5; i++) {
    stdout.write("Student name: ");
    String? name = stdin.readLineSync()!;

    stdout.write("The score: ");
    String? input = stdin.readLineSync()!;
    int score = int.parse(input);

    students[name] = score;
  }

  String topStudent = students.keys.first;
  int topScore = students[topStudent]!;

  students.forEach((name, score) {
    if (score > topScore) {
      topStudent = name;
      topScore = score;
    }
  });

  print("Top score is $topScore for $topStudent");
}

// task_22
void task_22() {
  List<int> ints = [23, 4, 45, 5675, 3, 23, 345, 456, 67, 3, 121, 43, 2];
  List<int> filteredInts = ints.where((x) => x > 50).toList();
  print("ints: $ints");
  print("filtered ints: $filteredInts");
}

// task_23
void task_23() {
  String vowels = "aeiou";
  stdout.write("Please enter a string to count vowels: ");
  String? string = stdin.readLineSync()!;
  int count = 0;
  for (int i = 0; i < string.length; i++) {
    if (vowels.contains(string[i])) {
      count++;
    }
  }
  print("$string has $count vowels.");
}

// task_24
void task_24() {
  stdout.write("Please enter a number to check if prime: ");
  String? input = stdin.readLineSync()!;
  int number = int.parse(input);
  if (isPrime(number)) {
    print("$number is prime.");
  } else {
    print("$number is not prime.");
  }
}

bool isPrime(int n) {
  if (n == 0)
    return false;
  else if (n == 1)
    return false;
  else if (n == 2 || n == 3)
    return true;
  else {
    for (int i = 3; i * i < n; i++) {
      if (n % i == 0) {
        return false;
      }
    }
  }
  return true;
}

// task_25
void task_25() {
  Random random = Random();
  List<int> numbers = List.generate(10, (n) => random.nextInt(101));
  print(numbers);
  numbers.sort();
  print(numbers);
  print("Smallest: ${numbers.first}");
  print("Largest: ${numbers.last}");
}

// task_26
void task_26() {
  stdout.write("Please enter 5 strings: ");
  List<String?> strings = stdin.readLineSync()!.split(" ");
  print(strings);
  strings.sort();
  print(strings);
}

// task_27
void task_27() {
  stdout.write("Please enter a sentence: ");
  List<String?> sentence = stdin.readLineSync()!.split(" ");
  for (int i = 0; i < sentence.length; i++) {
    print("${sentence[i]} ${sentence[i]!.length}");
  }
}

// task_28
void task_28() {
  Map<String, int> cities = {
    "Cairo": 9500000,
    "Giza": 8800000,
    "Luxor": 506588,
    "Aswan": 348000,
    "Port Said": 760000,
  };

  cities.forEach((city, population) {
    if (population > 1000000) {
      print("$city: $population");
    }
  });
}

// task_29
void task_29() {
  stdout.write("Please enter a string: ");
  String? string = stdin.readLineSync()!;
  String reversedString = "";
  for (int i = 0; i < string.length; i++) {
    reversedString += string[i];
  }
  print("Original: $string");
  print("Reversed: $reversedString");
}

// task_30
void task_30() {
  stdout.write("Please enter some numbers: ");
  List<String?> input = stdin.readLineSync()!.split(" ");
  int evenSum = 0, oddSum = 0;
  for (int i = 0; i < input.length; i++) {
    if (int.parse(input[i]!) % 2 == 0) {
      evenSum += int.parse(input[i]!);
    } else {
      oddSum += int.parse(input[i]!);
    }
  }
  print("Even Sum: $evenSum");
  print("Odd Sum: $oddSum");
}

// task_31
void task_31() {
  //TODO
}

// task_32
void task_32() {
  Random random = Random();
  int num1 = random.nextInt(13);
  int num2 = random.nextInt(13);
  stdout.write("$num1 x $num2 = ");
  String? input = stdin.readLineSync()!;
  if (input == (num1 * num2).toString()) {
    print("Correct.");
  } else {
    print("Wrong.");
    print("$num1 x $num2 = ${num1 * num2}");
  }
}

// task_33
void task_33() {
  Map<String, int> stock = {"Apple": 10, "Banana": 8, "Orange": 15, "Milk": 5};
  print("Our products: ");
  stock.forEach((product, price) {
    print("$product: $price");
  });
  while (true) {
    stdout.write("Please enter a product name to buy. or exit to quit.");
    String? input = stdin.readLineSync()!;
    if (input == "exit") {
      break;
    }
    if (stock.containsKey(input)) {
      stdout.write("Please enter the quantity: ");
      int? quantity = int.parse(stdin.readLineSync()!);
      if (stock[input]! >= quantity) {
        stock[input] = stock[input]! - quantity;
      } else {
        print("No enough quantity.");
      }
    } else {
      print("We don't have this product.");
    }
  }
}

// task_ 34
void task_34() {
  stdout.write("Please enter a number: ");
  int? number = int.parse(stdin.readLineSync()!);
  for (int i = 0; i <= number; i++) {
    print("fibonacci($i) = ${fibonacci(i)}");
  }
}

int fibonacci(int n) {
  if (n == 0)
    return 0;
  else if (n == 1)
    return 1;
  else
    return fibonacci(n - 1) + fibonacci(n - 2);
}

// task_35
void task_35() {
  stdout.write("Please enter a sentence: ");
  List<String?> string = stdin.readLineSync()!.split(" ");
  for (int i = 0; i < string.length; i++) {
    string[i] =
        (string[i]![0].toUpperCase() + string[i]!.substring(1).toLowerCase());
  }
  print(string.join(" "));
}

// task_36
void task_36() {
  stdout.write("Please enter the brand and the year of the car: ");
  List<String?> carInfo = stdin.readLineSync()!.split(" ");
  Car car = Car(brand: carInfo[0]!, year: int.parse(carInfo[1]!));
  print(car);
}

class Car {
  String? brand;
  int? year;

  Car({required String brand, required int year}) {
    this.brand = brand;
    this.year = year;
  }

  @override
  String toString() {
    return "This is a $brand from $year";
  }
}

// task_37
void task_37() {
  BankAccount account = BankAccount();
  while (true) {
    print("1-show balance \n2-deposit \n3-withdraw \n4-exit");
    stdout.write("Choise: ");
    String? choise = stdin.readLineSync()!;
    if (choise == "1")
      print(account.balance);
    else if (choise == "2")
      account.deposit();
    else if (choise == "3")
      account.withdraw();
    else if (choise == "4")
      break;
    else
      print("Invalid Input.");
  }
}

class BankAccount {
  double? balance;
  BankAccount() {
    balance = 0;
  }

  void deposit() {
    stdout.write("Please enter an amount: ");
    double? amount = double.parse(stdin.readLineSync()!);
    balance = balance! + amount;
    print("Your balance is: $balance");
  }

  void withdraw() {
    stdout.write("Please enter an amount: ");
    double? amount = double.parse(stdin.readLineSync()!);
    if (amount > balance!) {
      print("Insufficient funds.");
      print("Your balance is: $balance");
    } else {
      balance = balance! - amount;
      print("Your balance is: $balance");
    }
  }
}

void task_50() {
  stdout.write("Please enter the length of the password: ");
  String? input = stdin.readLineSync()!;
  int length = int.parse(input);
  const String characters = 'qwertyuiopasdfghjklzxcvbnm0123456789';
  Random random = Random.secure();
  String password = '';

  for (int i = 0; i < length; i++) {
    password += characters[random.nextInt(characters.length)];
  }

  print("Your password: $password");
}

void main() {
  task_36();
}
