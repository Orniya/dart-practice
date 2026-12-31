void main() {
  // ===============================
  // CREATE SET
  // ===============================
  var fruits = {"Apple", "Banana", "Orange"};
  print("Original set: $fruits");

  // ===============================
  // ADD ITEM
  // ===============================
  fruits.add("Mango");
  print("After adding Mango: $fruits");

  // ===============================
  // ADD MULTIPLE ITEMS
  // ===============================
  fruits.addAll({"Pineapple", "Grapes"});
  print("After adding multiple items: $fruits");

  // ===============================
  // REMOVE ITEM
  // ===============================
  fruits.remove("Banana");
  print("After removing Banana: $fruits");

  // ===============================
  // CHECK IF ITEM EXISTS
  // ===============================
  print("Contains Apple? ${fruits.contains("Apple")}");
  print("Contains Banana? ${fruits.contains("Banana")}");

  // ===============================
  // GET LENGTH
  // ===============================
  print("Set length: ${fruits.length}");

  // ===============================
  // LOOP THROUGH SET
  // ===============================
  print("Loop using for-in:");
  for (var fruit in fruits) {
    print(fruit);
  }

  print("Loop using forEach:");
  fruits.forEach((fruit) => print(fruit));

  // ===============================
  // INTERSECTION (COMMON ITEMS)
  // ===============================
  var tropicalFruits = {"Mango", "Pineapple", "Papaya"};
  var commonFruits = fruits.intersection(tropicalFruits);
  print("Common fruits: $commonFruits");

  // ===============================
  // UNION (ALL UNIQUE ITEMS)
  // ===============================
  var allFruits = fruits.union(tropicalFruits);
  print("Union of fruits: $allFruits");

  // ===============================
  // DIFFERENCE (ITEMS ONLY IN FIRST SET)
  // ===============================
  var uniqueFruits = fruits.difference(tropicalFruits);
  print("Fruits only in first set: $uniqueFruits");

  // ===============================
  // CLEAR SET
  // ===============================
  fruits.clear();
  print("After clear: $fruits");

  // ===============================
  // FINAL SET (Flutter best practice)
  // ===============================
  final uniqueSkills = {"Flutter", "Dart", "Firebase"};
  print("Final skill set: $uniqueSkills");

  // ===============================
  // SET WITH MIXED TYPES (USE dynamic)
  // ===============================
  Set<dynamic> mixedSet = {
    "Orniya",
    18,
    true,
    ["Flutter", "Dart"],
  };
  print("Mixed set: $mixedSet");

  // ===============================
  // ACCESS NESTED LIST FROM SET
  // ===============================
  var nestedList = mixedSet.firstWhere((element) => element is List);
  print("First skill in nested list: ${nestedList[0]}");
}
