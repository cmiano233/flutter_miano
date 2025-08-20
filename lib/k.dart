void main() {
  int age = 20;
  double height = 5.3;
  String name = "Wednesday Addams";
  bool isStudent = true;

  print("Name: $name, Age: $age, Height: $height, Is Student: $isStudent");

  // List or Map
  List<String> fruits = ["Apple", "Banana", "Mango"];
  print("Fruits: $fruits");

  Map<String, String> student = {
    "id": "2023-001",
    "course": "BSIT"
  };
  print("Student Map: $student");

  // for loop
  for (int i = 1; i <= 5; i++) {
    print("For loop: $i");
  }

  //while loop
  int j = 1;
  while (j <= 5) {
    print("While loop: $j");
    j++;
  }


  final String school = "Mater Dei College"; 
  const String country = "Philippines";     

  print("Final: $school, Const: $country");
}

// the code shows how to declare variables, use list/maps, for loop, while loop, and final/const variable in Dart.


//Part 3
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const PrelimApp(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PrelimApp extends StatefulWidget {
  const PrelimApp({super.key});

  @override
  State<PrelimApp> createState() => _PrelimAppState();
}

class _PrelimAppState extends State<PrelimApp> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    Center(
      child: Text(
        "Steps to Setup Flutter/Dart:\n"
        "1. Install Flutter SDK\n"
        "2. Setup PATH environment\n"
        "3. Install Android Studio / VS Code\n"
        "4. Run flutter doctor\n"
        "5. Create new project (flutter create projectName)\n"
        "6. Run the project (flutter run)",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16),
      ),
    ),
    Center(
      child: Text(
        "Flutter vs Dart:\n\n"
        "Flutter → Framework for building cross-platform apps.\n"
        "Dart → Programming language used by Flutter.",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Prelim App"),
        backgroundColor: Colors.blueGrey,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.lightBlueAccent, 
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
