/*Covers:
Variables
nullable and non-nullable
var, final and const
compile time and run time
late
data types
operators(skipped bitwise)
control flow
*/

void main() {
  // 1. Variables
  // declaring
  var name = "orniya"; //inferred or implicit
  String name1 = "orniya"; // explicit

  // 2. Nullable vs non nullable
  String? namee;
  print(namee);

  // 3. Null safety: to prevent accessing of variables set to null
  // e.g: The following will give an error b/c a non-nullable variable is not assigned a value before accessing
  // String department;
  // print(department);

  // 4. var, const and final:
  // variables initialized with var can later be changed but the opposite is true for final and const
  // const is a compile time modifier, so it must be known before running e.g: value of a non-nullable variable
  // final is a run-time modifier, so it's calculated when program runs e.g: DateTime.now()
  // const is also used to declare constants and constructors for objects in classes
  // e.g
  const double pi = 3.14;
  print(pi);
  //  the constructor part will be covered in 'classes' section

  // 6. data types: Numbers(int and double), strings and bools(True and False)
  int age = 22;
  double height = 157.1;
  String dpt = "Software Engineering";
  bool isFemale = true; //N.B: booleans are lowercase(true & false)
  // String interpolation
  print("my name is $name");

  // 7. Operators:
  // i. type test operators: is & is!
  print(name is String);
  print(name is! String);
  // ii. typecast: as :- tells dart “trust me this variable is such type
  // iii. assignment operators: ==(assigns), ?=(check if it's null and then assigns)
  // iv. conditional operators: ternary : condn ? exp1 : exp2(if the condn is true, executes exp1 otherwise it executes exp2)
  // Null-coalescing/aware operator exp1?? exp2 (returns exp1 if it's not null otherwise it goes with exp 2)
  var Result = 3 > 2 ? "it's true" : "It's false";
  print(Result); // ternary operator
  String? address = "charlvielle";
  print(address ?? "unknown"); // null coalescing operator
  // v. / divides and returns double but ~/divides and returns an integer(floor funcyion but truncates towards zero)

  // 8. Control flow:
  // if....else
  // N.B: condition must return a bool, unlike js, dart doesn't allow non-boolean conditions
  // e.g if (age){}is not valid
  int mark = 93;
  if (mark >= 90) {
    print("A+");
  } else if (mark >= 80) {
    print("A");
  } else {
    print("check the grade calculation table");
  }
  // switch statement:
  // N.B:  Cases must be constant values and we must use break (unless using return or throw)
  String fruit = "mango";
  switch (fruit) {
    case 'apple':
      print("this is an apple");
      break;
    case 'mango':
      print("this is a mango");
      break;
    default:
      print("unknown fruit");
  }
  // loops: for, for....in, while, do....while
  // for loops: 'for' and 'for in'
  // e.g:
  for (int i = 0; i <= 5; i++) {
    // for
    print(i);
  }
  var fruits = ["apple", "banana", "mango"]; //for....in
  for (var fruit in fruits) {
    print(fruit);
  }
  //while:
  int i = 0;
  while (i < 5) {
    print(i);
    i++;
  }
  // do....: rarely used so no need for example
  // break(stops loop immediately) and continue(skips current iterations)

  // 5. part 2
  int ID = 2246;
  print(ID);
}

// 5. part 1:  late modifier
// it's like promising the compiler, that we will assign a value to the declared variable not now but later
// It's mostly used to declare objects inside a class b/c dart requires immediate assignmnent of object variable
// e.g: the following gives an error(because neither late modifier is used nor the variable is immediately assigned):
// class Person {
//   int ID;
// }
// but the following is valid:
class Person {
  late int ID;
}

// N.B: classes should be outside the main function.
