import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// STATIC: Main Application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Study Planner',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

// STATIC: Home Screen
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: AppBar
      appBar: AppBar(
        title: const Text('My Study Planner'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      // STATIC: Main Body
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STATIC: Heading
            const Text(
              'My Study Goals',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            // STATIC: First Study Goal
            Card(
              child: ListTile(
                leading: const Icon(Icons.phone_android, color: Colors.blue),
                title: const Text('Flutter Development'),
                subtitle: const Text('Study Hours: 3 hours'),
                trailing: const Icon(Icons.school),
              ),
            ),

            // STATIC: Second Study Goal
            Card(
              child: ListTile(
                leading: const Icon(Icons.storage, color: Colors.green),
                title: const Text('Database Management'),
                subtitle: const Text('Study Hours: 2 hours'),
                trailing: const Icon(Icons.school),
              ),
            ),

            // STATIC: Third Study Goal
            Card(
              child: ListTile(
                leading: const Icon(Icons.code, color: Colors.orange),
                title: const Text('Software Engineering'),
                subtitle: const Text('Study Hours: 4 hours'),
                trailing: const Icon(Icons.school),
              ),
            ),
          ],
        ),
      ),

      // STATIC: Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
