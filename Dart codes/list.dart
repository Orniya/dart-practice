void main() {
  // ===============================
  // CREATE LIST
  // ===============================
  var myList = [1, 2, 3];
  print("Original list: $myList");

  // ===============================
  // ACCESS ITEM
  // ===============================
  print("First item: ${myList[0]}");

  // ===============================
  // CHANGE AN ITEM
  // ===============================
  myList[0] = 10;
  print("After change: $myList");

  // ===============================
  // CREATE EMPTY LIST
  // ===============================
  List<int> emptyList = [];
  print("Empty list: $emptyList");

  // ===============================
  // ADD TO EMPTY LIST
  // ===============================
  emptyList.add(5);
  print("After add: $emptyList");

  // ===============================
  // ADD MULTIPLE ITEMS
  // ===============================
  emptyList.addAll([6, 7, 8]);
  print("After addAll: $emptyList");

  // ===============================
  // INSERT AT SPECIFIC POSITION
  // ===============================
  emptyList.insert(1, 100);
  print("After insert at index 1: $emptyList");

  // ===============================
  // INSERT MANY AT POSITION
  // ===============================
  emptyList.insertAll(2, [200, 300]);
  print("After insertAll: $emptyList");

  // ===============================
  // REMOVE FROM LIST (by value)
  // ===============================
  emptyList.remove(100);
  print("After remove value 100: $emptyList");

  // ===============================
  // REMOVE AT SPECIFIC INDEX
  // ===============================
  emptyList.removeAt(0);
  print("After removeAt index 0: $emptyList");

  // ===============================
  // REMOVE LAST
  // ===============================
  emptyList.removeLast();
  print("After removeLast: $emptyList");

  // ===============================
  // GET LENGTH
  // ===============================
  print("Length: ${emptyList.length}");

  // ===============================
  // CHECK IF EMPTY
  // ===============================
  print("Is empty: ${emptyList.isEmpty}");
  print("Is not empty: ${emptyList.isNotEmpty}");

  // ===============================
  // LOOP THROUGH LIST
  // ===============================
  print("Loop using for:");
  for (int item in emptyList) {
    print(item);
  }

  // ===============================
  // LOOP USING forEach (Flutter common)
  // ===============================
  print("Loop using forEach:");
  emptyList.forEach((item) {
    print(item);
  });

  // ===============================
  // MAP (VERY IMPORTANT FOR FLUTTER)
  // Transform list
  // ===============================
  var doubled = emptyList.map((item) {
    return item * 2;
  }).toList();

  print("Doubled list: $doubled");

  // ===============================
  // WHERE (FILTER) - VERY IMPORTANT
  // ===============================
  var filtered = doubled.where((item) {
    return item > 10;
  }).toList();

  print("Filtered (>10): $filtered");

  // ===============================
  // CONTAINS
  // ===============================
  print("Contains 200: ${emptyList.contains(200)}");

  // ===============================
  // CLEAR LIST
  // ===============================
  emptyList.clear();
  print("After clear: $emptyList");

  // ===============================
  // FINAL LIST (Flutter best practice)
  // ===============================
  final flutterList = [1, 2, 3];
  print("Final list: $flutterList");

  // ===============================
  // LIST OF STRINGS (Flutter UI example)
  // ===============================
  List<String> names = ["Orniya", "Flutter", "Dart"];

  names.add("Developer");

  print("Names list:");
  names.forEach(print);
}

/*
These are necessary for flutter:

list.add(item);
list.addAll(items);
list.remove(item);
list.map(...)
list.where(...)
list.length

*/
