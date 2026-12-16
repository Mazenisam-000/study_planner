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
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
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
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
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
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 15),

            // STATIC: First Study Goal
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: Icon(
                  Icons.phone_android,
                  color: Colors.blue,
                  size: 32,
                ),
                title: Text(
                  'Flutter Development',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Study Hours: 3 hours'),
                trailing: Icon(Icons.school, color: Colors.blue),
              ),
            ),

            // STATIC: Second Study Goal
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: Icon(Icons.storage, color: Colors.green, size: 32),
                title: Text(
                  'Database Management',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Study Hours: 2 hours'),
                trailing: Icon(Icons.school, color: Colors.green),
              ),
            ),

            // STATIC: Third Study Goal
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: Icon(Icons.code, color: Colors.orange, size: 32),
                title: Text(
                  'Software Engineering',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Study Hours: 4 hours'),
                trailing: Icon(Icons.school, color: Colors.orange),
              ),
            ),
          ],
        ),
      ),

      // STATIC: Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
