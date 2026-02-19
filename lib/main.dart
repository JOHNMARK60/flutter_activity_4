import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/* =========================
   STATELESS WIDGET
   =========================
   App structure (does not change)
*/
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentInfoPage(),
    );
  }
}

/* =========================
   STATEFUL WIDGET
   =========================
   Year Level can change
*/
class StudentInfoPage extends StatefulWidget {
  const StudentInfoPage({super.key});

  @override
  State<StudentInfoPage> createState() => _StudentInfoPageState();
}

/* =========================
   STATE CLASS
   =========================
*/
class _StudentInfoPageState extends State<StudentInfoPage> {

  // Default Year Level
  String yearLevel = "3rd Year";

  // Function to change year level
  void changeYearLevel() {
    setState(() {
      if (yearLevel == "3rd Year") {
        yearLevel = "4th Year";
      } else {
        yearLevel = "3rd Year";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Basic Information App"),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Text(
                "Student Information",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              const Text(
                "Name: John Mark Yecyec",
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 5),

              const Text(
                "Program: Information Technology",
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 5),

              // This text CHANGES (Stateful)
              Text(
                "Year Level: $yearLevel",
                style: const TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: changeYearLevel,
                child: const Text("Change Year Level"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
