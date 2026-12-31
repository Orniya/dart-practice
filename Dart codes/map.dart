void main() {
  // ===============================
  // CREATE MAP
  // ===============================
  var person = {"name": "Orniya", "age": 18, "city": "Addis Ababa"};

  print("Original map: $person");

  // ===============================
  // ACCESS VALUE
  // ===============================
  print("Name: ${person["name"]}");
  print("Age: ${person["age"]}");

  // ===============================
  // ADD NEW KEY-VALUE
  // ===============================
  person["country"] = "Ethiopia";
  print("After adding country: $person");

  // ===============================
  // CHANGE VALUE
  // ===============================
  person["age"] = 19;
  print("After changing age: $person");

  // ===============================
  // CREATE EMPTY MAP
  // ===============================
  Map<String, dynamic> emptyMap = {};
  print("Empty map: $emptyMap");

  // ===============================
  // ADD ITEMS TO EMPTY MAP
  // ===============================
  emptyMap["title"] = "Flutter Developer";
  emptyMap["experience"] = 1;

  print("After adding items: $emptyMap");

  // ===============================
  // ADD MULTIPLE ITEMS
  // ===============================
  emptyMap.addAll({"company": "Google", "remote": true});

  print("After addAll: $emptyMap");

  // ===============================
  // REMOVE ITEM BY KEY
  // ===============================
  emptyMap.remove("remote");
  print("After remove 'remote': $emptyMap");

  // ===============================
  // CHECK IF KEY EXISTS
  // ===============================
  print("Has key 'title': ${emptyMap.containsKey("title")}");

  // ===============================
  // CHECK IF VALUE EXISTS
  // ===============================
  print("Has value 'Google': ${emptyMap.containsValue("Google")}");

  // ===============================
  // GET ALL KEYS
  // ===============================
  print("Keys: ${emptyMap.keys}");

  // ===============================
  // GET ALL VALUES
  // ===============================
  print("Values: ${emptyMap.values}");

  // ===============================
  // GET LENGTH
  // ===============================
  print("Length: ${emptyMap.length}");

  // ===============================
  // LOOP THROUGH MAP (IMPORTANT)
  // ===============================
  print("Loop using forEach:");

  emptyMap.forEach((key, value) {
    print("$key : $value");
  });

  // ===============================
  // LOOP THROUGH KEYS
  // ===============================
  print("Loop keys:");

  for (var key in emptyMap.keys) {
    print(key);
  }

  // ===============================
  // LOOP THROUGH VALUES
  // ===============================
  print("Loop values:");

  for (var value in emptyMap.values) {
    print(value);
  }

  // ===============================
  // UPDATE VALUE SAFELY
  // ===============================
  emptyMap.update("experience", (value) => value + 1);

  print("After update: $emptyMap");

  // ===============================
  // PUT IF ABSENT
  // ===============================
  emptyMap.putIfAbsent("salary", () => 5000);

  print("After putIfAbsent: $emptyMap");

  // ===============================
  // CLEAR MAP
  // ===============================
  emptyMap.clear();
  print("After clear: $emptyMap");

  // ===============================
  // FINAL MAP (Flutter best practice)
  // ===============================
  final user = {"id": 1, "username": "orniya", "isLoggedIn": true};

  print("Final user map: $user");

  // ===============================
  // MAP WITH MIXED TYPES (VERY IMPORTANT FOR FLUTTER APIs)
  // ===============================
  Map<String, dynamic> apiResponse = {
    "name": "Orniya",
    "age": 18,
    "skills": ["Flutter", "Dart"],
    "isStudent": true,
  };

  print("API Response: $apiResponse");

  // ===============================
  // ACCESS NESTED LIST FROM MAP
  // ===============================
  print("First skill: ${apiResponse["skills"][0]}");
}
